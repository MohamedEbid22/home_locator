import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/data/egypt_places_seed.dart';
import 'package:home_locator/data/model/place_entity.dart';
import 'package:home_locator/data/services/places_service.dart';

class CityPickerBottomSheet extends StatefulWidget {
  const CityPickerBottomSheet({super.key});

  @override
  State<CityPickerBottomSheet> createState() => _CityPickerBottomSheetState();
}

class _CityPickerBottomSheetState extends State<CityPickerBottomSheet> {
  final TextEditingController _search = TextEditingController();
  List<PlaceEntity> _filtered = List.from(egyptPlacesSeed);
  bool _loading = false;

  void _applyFilter(String q) {
    q = q.trim().toLowerCase();
    setState(() {
      _filtered =
          egyptPlacesSeed.where((p) {
            final n = p.name.toLowerCase();
            return q.isEmpty || n.contains(q);
          }).toList();
    });
  }

  Future<void> _select(PlaceEntity p) async {
    setState(() => _loading = true);
    String? placeId = p.placeId;

    if (placeId == null) {
      placeId = await PlacesService.resolvePlaceId(p.name);
    }

    setState(() => _loading = false);
    if (!mounted) return;

    // ارجع دايمًا، حتى لو placeId == null (fallback بالاسم)
    if (placeId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('لم يتم حل place_id — سيتم استخدام الاسم في البحث'),
          duration: Duration(seconds: 2),
        ),
      );
    }
    Navigator.pop(context, p.copyWith(placeId: placeId));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 4,
              width: 44,
              margin: EdgeInsets.only(bottom: 12.h),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            TextField(
              controller: _search,
              onChanged: _applyFilter,
              decoration: InputDecoration(
                hintText: 'Search city/area in Egypt',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                isDense: true,
              ),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: Stack(
                children: [
                  ListView.separated(
                    itemCount: _filtered.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final p = _filtered[i];
                      return ListTile(
                        title: Text(p.name),
                        subtitle:
                            p.placeId != null
                                ? Text(
                                  'place_id: ${p.placeId}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                )
                                : const Text('Tap to resolve place_id'),
                        onTap: () => _select(p),
                      );
                    },
                  ),
                  if (_loading)
                    Container(
                      color: Colors.black12,
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
