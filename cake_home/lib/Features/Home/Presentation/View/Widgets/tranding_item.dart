/*
class TrandingItem extends ConsumerWidget {
  const TrandingItem({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.of(context).size.width;
    final trendingState = ref.watch(categoryNotifier);
    return trendingState.when(
      data: (categoryList) {
        return SliverGrid(
          delegate: SliverChildBuilderDelegate((context, index) {
            final categoryItem = categoryList[index];
            return LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: w < 160
                      ? smallLayout(w: w)
                      : LargeLayout(w: w, cardData: categoryItem.categories),
                );
              },
            );
          }, childCount: categoryList.length),

          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: width <= 360
                ? width / 2
                : width < 600
                ? 250
                : width < 900
                ? 220
                : 200,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,

            childAspectRatio: 0.75,
          ),
        );
      },

      loading: () => const SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: CircularProgressIndicator(),
          ),
        ),
      ),
      error: (error, stackTrace) =>
          SliverToBoxAdapter(child: Center(child: Text(error.toString()))),
    );
  }
}
*/
