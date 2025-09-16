import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:meals_app/categories.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/filters_screens.dart';
import 'package:meals_app/screens/meals.dart';
import 'package:meals_app/widgets/main_drawer.dart';

const kInitialFilters = {
  Filters.glutenFree: false,
  Filters.lactoseFree: false,
  Filters.vegiterian: false,
  Filters.vegan: false
};

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});


  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {

  int _selectedPageIndex = 0;
  var activePageTitle = 'Categories';
  final List<Meal> _favoriteMeals = [];
  Map<Filters, bool> _selectedFilter = kInitialFilters;

  void _showInfoMessage(String message){
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message))
    );
  }

  void toggleMealFavoriteStatus(Meal meal){

    final isExisting = _favoriteMeals.contains(meal);
    if(isExisting){
      setState(() {
        
        _favoriteMeals.remove(meal);
      });
      _showInfoMessage("meal removed from the favorites");
    }
    else{
     setState(() {
        _favoriteMeals.add(meal);
     });
     _showInfoMessage("meal added to the  favorites");
    }
  }

void selectPage(int index){
    setState(() {
      _selectedPageIndex = index;
      // activePageTitle = 'Favorites';
    });
}

void _setScreen(String identifier) async{
   Navigator.pop(context);
  if(identifier=='filters'){
    final result = await Navigator.of(context).push<Map<Filters, bool>>(
      MaterialPageRoute(builder: (ctx)=> FiltersScreens(currentFilters: _selectedFilter,))
    );
    print(result);
    setState(() {
      _selectedFilter = result ?? kInitialFilters;
    });
    // Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (ctx)=>FiltersScreens()));
  }else{
    Navigator.pop(context);
  }
}
  @override
  Widget build(BuildContext context) {
    final availableMeals = dummyMeals.where((meal){
      if(_selectedFilter[Filters.glutenFree]! && !meal.isGlutenFree){
        return false;
      }

      if(_selectedFilter[Filters.lactoseFree]! && !meal.isLactoseFree){
        return false;
      }

      if(_selectedFilter[Filters.vegan]! && !meal.isVegan){
        return false;
      }

      if(_selectedFilter[Filters.vegiterian]! && !meal.isVegeterian){
        return false;
      }
      return true;  
    }
    
    ).toList();


    Widget activePage =  CategoriesScreen(onToggleFavorite: toggleMealFavoriteStatus, availableMeals: availableMeals,);

    if(_selectedPageIndex == 1){
      print("running fav");
      activePage = MealsScreen( meals: _favoriteMeals, onToggleFavorite: toggleMealFavoriteStatus,);
      activePageTitle = "Your Favorites";
    }
    else{
      print("running cat");
      activePage = CategoriesScreen(onToggleFavorite: toggleMealFavoriteStatus, availableMeals: availableMeals,);
      activePageTitle = "Categories";
    }
    return  Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
      ),
      drawer: MainDrawer(onSelectScreen:  _setScreen,),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){selectPage(index);},
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.set_meal), label: "Categories"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Favorites"),

        ],
      ),
    );
  }
}