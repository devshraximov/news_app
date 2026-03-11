import 'package:news_app/core/paged_sliver_list/paged_sliver_list.dart';
import 'package:news_app/feature/home/presentation/cubit/news/news_cubit.dart';
import 'package:news_app/news_app.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kun Yangiliklari"),
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          return PagedSliverList<NewsModel>(
            items: state.items,
            isLoading: state.isLoading,
            hasMore: state.hasMore,
            error: state.error,
            onLoadMore: () => context.read<NewsCubit>().fetchMore(),
            onRefresh: () => context.read<NewsCubit>().refresh(),
            itemBuilder: (context, items, index) {
              final news = items[index];

              return Column(
                children: [
                  Image.network(news.urlToImage ?? ''),
                  Text(news.title ?? ''),
                ],
              );
            },
            emptyBuilder: (_) => const Center(child: Text("No news available")),
          );

          /// agarda Grid View kerak bolsa
          // return PagedSliverGrid<NewsModel>(
          //   items: state.items,
          //   isLoading: state.isLoading,
          //   hasMore: state.hasMore,
          //   error: state.error,
          //   onLoadMore: () => context.read<NewsCubit>().fetchMore(),
          //   onRefresh: () => context.read<NewsCubit>().refresh(),
          //   itemBuilder: (context, items, index) {
          //     final news = items[index];
          //     return Column(
          //       children: [
          //         Image.network(news.urlToImage ?? ''),
          //         Text(news.title ?? ''),
          //       ],
          //     );
          //   },
          //   emptyBuilder: (_) => const Center(child: Text("No news available")),
          // );
        },
      ),
    );
  }
}
