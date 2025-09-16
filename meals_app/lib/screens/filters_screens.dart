import 'package:flutter/material.dart';
import 'package:meals_app/screens/tabs.dart';
import 'package:meals_app/widgets/main_drawer.dart';


enum Filters{
  glutenFree,
  lactoseFree,
  vegiterian,
  vegan
}

class FiltersScreens extends StatefulWidget {
  const FiltersScreens({super.key, required this.currentFilters});
  final Map<Filters, bool> currentFilters;

  @override
  State<FiltersScreens> createState() => _FiltersScreensState();
}

class _FiltersScreensState extends State<FiltersScreens> {

  var _glutenFreeFilterSet = false;
  var _lactoseFreeSet = false;
  var _vegan = false;
  var _vegiterian = false;

  bool _func(){
return false;
  }
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _glutenFreeFilterSet = widget.currentFilters[Filters.glutenFree]!;
    _lactoseFreeSet = widget.currentFilters[Filters.lactoseFree]!;
    _vegiterian  = widget.currentFilters[Filters.vegiterian]!;
    _vegan = widget.currentFilters[Filters.vegan]!;
  }


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text("your filteres"),
        ),
        drawer: MainDrawer(onSelectScreen: (identifier){
          Navigator.pop(context);
          if(identifier=='meals'){
            Navigator.of(context).push(MaterialPageRoute(builder: (ctx)=> TabsScreen()));
          }
        }),
        body: WillPopScope(
          onWillPop: ()async{
            Navigator.of(context).pop({
              Filters.glutenFree: _glutenFreeFilterSet,
              Filters.lactoseFree: _lactoseFreeSet,
              Filters.vegiterian: _vegiterian,
              Filters.vegan: _vegan
            });
            return false;
          },
          child: Column(
            children: [
              SwitchListTile(value: _glutenFreeFilterSet, onChanged: (isChecked){
                setState(() {
                  _glutenFreeFilterSet = isChecked;
                });
              },
              title: Text("Gluten Free"),
              subtitle: Text("Only Include Glutene Free Milk"),
              activeColor: Colors.blueGrey,
              contentPadding: EdgeInsets.only(left: 34, right: 24),
              ),
          
              SwitchListTile(value: _lactoseFreeSet, onChanged: (isChecked){
                setState(() {
                  _lactoseFreeSet = isChecked;
                });
              },
              title: Text("Lactose Free"),
              subtitle: Text("Only Include Lactose Free Milk"),
              activeColor: Colors.blueGrey,
              contentPadding: EdgeInsets.only(left: 34, right: 24),
              ),
          
              SwitchListTile(value: _vegan, onChanged: (isChecked){
                setState(() {
                  _vegan = isChecked;
                });
              },
              title: Text("Vegan"),
              subtitle: Text("Only Include Vegan Food Products"),
              activeColor: Colors.blueGrey,
              contentPadding: EdgeInsets.only(left: 34, right: 24),
              ),
          
          
          
              SwitchListTile(value: _vegiterian, onChanged: (isChecked){
                setState(() {
                  _vegiterian = isChecked;
                });
              },
              title: Text("Vegiterian"),
              subtitle: Text("Only Include Vegiterian Food Products"),
              activeColor: Colors.blueGrey,
              contentPadding: EdgeInsets.only(left: 34, right: 24),
              ),
              
            ],
          ),
        ),
    );
  }
}