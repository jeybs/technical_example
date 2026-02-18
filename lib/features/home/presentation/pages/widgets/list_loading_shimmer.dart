import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ListLoadingShimmer extends StatelessWidget {
  const ListLoadingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 8,
      itemBuilder: (BuildContext _ctx, int position) {
        return Padding(
          padding: const EdgeInsets.only(top: 16.0),
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              height: 40.0,
              width: MediaQuery.of(context).size.width,
              color: Colors.grey[600],
            ),
          ),
        );
      },
    );
  }
}
