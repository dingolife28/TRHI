import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import '../blog/blog_card.dart';
import '../blog/blog_link.dart';
import '../blog/featured_static_articles.dart';
import '../i18n/language_scope.dart';
import 'mandala_layer.dart';

class BlogPreviewSection extends StatelessWidget {
  const BlogPreviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final isMobile = context.isCompact;
    final preview = featuredStaticArticles;

    return Container(
      color: AppColors.canvasLight,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -60,
            bottom: -60,
            child: MandalaLayer(
              opacity: 0.05,
              size: 450,
              initialRotationDeg: 220,
              rotationSpeedSec: 0,
              invert: false,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? AppSpacing.xl : AppSpacing.band,
              vertical: AppSpacing.band,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.journalEyebrow,
                    style: AppTextStyles.eyebrow.copyWith(
                        color: AppColors.brand, letterSpacing: 1.5)),
                const SizedBox(height: AppSpacing.lg),
                Text(t.journalHeading,
                    style: AppTextStyles.displayLG.copyWith(
                        color: AppColors.ink)),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  t.journalDescription,
                  style: AppTextStyles.bodyLG.copyWith(color: AppColors.stone),
                ),
                const SizedBox(height: AppSpacing.band),

                if (isMobile)
                  Column(
                    children: preview
                        .map((a) => Padding(
                              padding: const EdgeInsets.only(
                                  bottom: AppSpacing.xl),
                              child: BlogCard(
                                post: a.$1,
                                onTap: () => openBlogArticle(a.$2),
                              ),
                            ))
                        .toList(),
                  )
                else
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: preview
                        .map((a) => Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: a == preview.last
                                      ? 0
                                      : AppSpacing.xl,
                                ),
                                child: BlogCard(
                                  post: a.$1,
                                  onTap: () => openBlogArticle(a.$2),
                                ),
                              ),
                            ))
                        .toList(),
                  ),

                const SizedBox(height: AppSpacing.xxl),

                Center(
                  child: OutlinedButton(
                    onPressed: openBlogIndex,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.ink,
                      side: const BorderSide(color: AppColors.ink),
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xxl,
                          vertical: AppSpacing.md),
                      shape: const StadiumBorder(),
                      textStyle: AppTextStyles.buttonLG,
                    ),
                    child: Text(t.readAllArticles),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
