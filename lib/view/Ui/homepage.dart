import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/model/headlinemodel.dart';
import 'package:news_app/view_model/news_view_model.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () {},
          icon: Image.asset('images/category_icon.png', height: 20, width: 20),
        ),
        title: Text(
          'News App',
          style: GoogleFonts.poppins(
            letterSpacing: 6,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              PopupMenuButton(
                initialValue: ,
                itemBuilder: (context) => [
                  PopupMenuItem(value: 'option1', child: Text('Option 1')),
                  PopupMenuItem(value: 'option2', child: Text('Option 2')),
                ],
              );
            },
            icon: Icon(Icons.data_array_sharp),
          ),
        ],
      ),
      body: ListView(
        children: [
          SizedBox(
            height: height * .55,
            width: width,
            child: FutureBuilder<NewsHeadlinesmodel>(
              future: NewsViewModel().fetchNews(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: SpinKitCircle(color: Colors.blue));
                } else if (snapshot.hasData) {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: snapshot.data!.articles!.length,

                    itemBuilder: (context, index) {
                      final article = snapshot.data!.articles![index];
                      DateTime dateTime = DateTime.parse(
                        snapshot.data!.articles![index].publishedAt ??
                            DateTime.now().toString(),
                      );
                      return SizedBox(
                        width: width * .9,

                        child: Stack(
                          alignment: Alignment.center,

                          children: [
                            /// IMAGE
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),

                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),

                                child: CachedNetworkImage(
                                  imageUrl: article.urlToImage ?? "",

                                  fit: BoxFit.cover,

                                  placeholder: (context, url) => const Center(
                                    child: SpinKitCircle(color: Colors.blue),
                                  ),

                                  errorWidget: (context, url, error) =>
                                      Container(
                                        color: Colors.grey,
                                        height: height * .4,
                                        width: width * .9,
                                        child: Center(
                                          child: Icon(
                                            Icons.error_outline,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ),
                                ),
                              ),
                            ),

                            /// CARD
                            Positioned(
                              bottom: 70,

                              child: Card(
                                elevation: 5,

                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),

                                child: Column(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(15),

                                      width: width * .7,

                                      child: Text(
                                        article.title ?? "No Title",

                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,

                                        textAlign: TextAlign.center,

                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      child: Row(
                                        children: [
                                          Text(
                                            snapshot
                                                    .data
                                                    ?.articles![index]
                                                    .source!
                                                    .name ??
                                                "Unknown Source",
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            "${dateTime.day}/${dateTime.month}/${dateTime.year}",
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                } else if (snapshot.hasError) {
                  return const Center(child: Text("Error loading news"));
                } else {
                  return const Center(child: Text("No data"));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
