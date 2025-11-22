import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/features/home/pages/main/logic/side_options/side_options_bloc.dart';
import 'package:kiwi/kiwi.dart';
import '../../../../../../core/design/app_image.dart';
import '../../../../../../core/utils/app_color.dart';
import '../../../../../../core/utils/spacing.dart';
import '../../../../../../core/utils/text_style_theme.dart';

class CustomSideOptions extends StatefulWidget {
  final List<int> selectedSideOptionsIndex;
  const CustomSideOptions({super.key, required this.selectedSideOptionsIndex});

  @override
  State<CustomSideOptions> createState() => _CustomSideOptionsState();
}

class _CustomSideOptionsState extends State<CustomSideOptions> {
  final sideOptionsBloc = KiwiContainer().resolve<SideOptionsBloc>();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder(
      bloc: sideOptionsBloc,
      builder: (context, state) {
        if (state is GetSideOptionsLoadingState) {
          return Center(
            child: CircularProgressIndicator(color: AppColor.mainColor),
          );
        } else if (state is GetSideOptionsSuccessState) {
          return SizedBox(
            height: 100.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => Container(
                width: 84.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.r),
                  color: Color(0xff3C2F2F),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 18.w,
                        vertical: 8.h,
                      ),
                      height: 61.h,
                      width: 84.w,
                      decoration: BoxDecoration(
                        color: AppColor.white,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(15.r),
                          bottomRight: Radius.circular(15.r),
                        ),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(0, 0),
                            blurRadius: 12,
                            color: Color(0xff000000).withValues(alpha: .15),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: AppImage(
                        state.list[index].image,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xff3C2F2F),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(15.r),
                            bottomRight: Radius.circular(15.r),
                          ),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0, 0),
                              blurRadius: 12,
                              color: Color(0xff000000).withValues(alpha: .15),
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              state.list[index].name,
                              style: TextStyleTheme.textStyle12Medium,
                            ),
                            Container(
                              height: 16.h,
                              width: 16.h,
                              decoration: BoxDecoration(
                                color: Color(0xffEF2A39),
                                shape: BoxShape.circle,
                              ),
                              child: InkWell(
                                onTap: () {
                                  final id = state.list[index].id;
                                  if (widget.selectedSideOptionsIndex.contains(id)) {
                                    setState(() {
                                      widget.selectedSideOptionsIndex.remove(id);
                                    });
                                  } else {
                                    setState(() {
                                      widget.selectedSideOptionsIndex.add(id);
                                    });
                                  }
                                },
                                child: Icon(
                                  widget.selectedSideOptionsIndex.contains(
                                        state.list[index].id,
                                      )
                                      ? Icons.done
                                      : Icons.add,
                                  color: AppColor.white,
                                  size: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              separatorBuilder: (context, index) => horizontalSpace(16),
              itemCount: state.list.length,
            ),
          );
        } else if (state is GetSideOptionsFailedState) {
          return Center(child: Text(state.msg));
        } else {
          return Center(child: Text("Failed"));
        }
      },
    );
  }
}
