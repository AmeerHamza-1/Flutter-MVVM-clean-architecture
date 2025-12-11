import 'package:flutter/material.dart';
import 'package:proj_using_mvvm/data/response/status.dart';
import 'package:proj_using_mvvm/utils/routes/routes_name.dart';
import 'package:proj_using_mvvm/viewmodel/movies_view_model.dart';
import 'package:proj_using_mvvm/viewmodel/user_view_model.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  MoviesViewModel moviesViewModel = MoviesViewModel();
  void initState() {
    // TODO: implement initState
    moviesViewModel.fetchMoviesApi();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final userPrefrences = Provider.of<UserViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        actions: [
          InkWell(
            onTap: () {
              userPrefrences.removeUser();
              Navigator.pushNamed(context, RoutesName.login);
            },
            child: Text("Logout"),
          ),
        ],
      ),
      body: Center(
        child: ChangeNotifierProvider(
          create: (BuildContext context) => moviesViewModel,
          child: Consumer<MoviesViewModel>(builder: (context, value, _) {
            switch (value.movies.status) {
              case Status.LOADING:
                return const Center(
                  child: CircularProgressIndicator(),
                );
              case Status.ERROR:
                return Text(value.movies.message.toString());
              case Status.COMPLETED:
                return ListView.builder(
                  itemCount: value.movies.data?.description?.length ?? 0,
                  itemBuilder: (context, index) {
                    final item = value.movies.data!.description![index];
                    return Card(
                      child: ListTile(
                        leading: Image.network(item.iMGPOSTER.toString(),
                        errorBuilder: (context, error, Stack){
                          return const Icon(Icons.error, color: Colors.red,);
                        },),
                        title: Text(item.tITLE.toString()),
                        subtitle: Text(item.yEAR.toString()),
                        trailing: Row(
                          children: [
                            Text(item.rANK.toString()),
                            const Icon(Icons.star, color: Colors.amber,),
                          ],
                        ),
                      ),
                    );
                  },
                );
              default:
                return const Center(child: Text("Something Went Wrong"));
            }
          }),
        ),
      ),
    );
  }
}
