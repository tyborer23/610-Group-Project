/* The repo's .sas7bdat inputs (beer_ingredients, beer_products, routes, demand,
   pricing, inventory) are re-created here row for row, so the bundle needs no data files. */
/* the cap-free run below reads all 385 demand rows; capping at obs=100 would make the model infeasible */
options obs=max;
libname proj ".";

data proj.beer_ingredients;
length Raw_Material $22 UOM $3;
input Raw_Material :$22. Availability Unit_Cost UOM :$3.;
datalines;
American_2_Row_Grain 30000 0.35 lbs
American_6_Row_Grain 8000 0.4 lbs
American_Crystal_Grain 5000 0.42 lbs
German_Vienna_Grain 5000 0.45 lbs
Flaked_Barley 5000 0.47 lbs
Light_Dry_Malt_Extract 2000 0.37 lbs
Hallertauer_Hops 500 0.32 lbs
Kent_Goldings_Hops 500 0.29 lbs
Tettnanger_Hops 500 0.31 lbs
Brewing_Labor 4032 18 hrs
;
run;
data proj.routes;
 length Name $40 Code $4 Route 8;
 infile datalines dsd dlm='|';
 input Name :$40. Code :$4. Route;
datalines;
Beer Market Co, Memorial Heights|BMC|2
Doberman's Bar & Grill|DBG|2
Crisp Heights|CH|3
Moon Tower Inn|MTI|1
Petrol Station|PS|3
Premium Draught|PD|2
Revelry on Richmond|RR|1
The Ginger Man|GM|1
The Hay Merchant|HM|1
Underdogs Pub|UP|2
Vintage Park Market H-E-B|HEB|3
Whole Foods Brewing|WFB|1
Whole Foods Market, Katy|WFK|4
Whole Foods Market, Montrose|WFM|2
Wooster's Garden|WG|1
World of Beer, Katy|WB|4
Old Star Pub & Brewery|OSPB|.
;
run;

data proj.pricing;
length Product $13;
input Product :$13. Selling_Price Break_Even_Price;
datalines;
Light_Ale 385 415
Golden_Ale 380 413
Freedom_Wheat 395 419
Berry_Wheat 390 417
Dark_Ale 390 417
Hearty_Stout 410 425
;
run;
data proj.inventory;
length Product $13;
input Product :$13. Initial_Inventory;
datalines;
Light_Ale 45
Golden_Ale 42
Freedom_Wheat 47
Berry_Wheat 10
Dark_Ale 41
Hearty_Stout 40
;
run;
data proj.beer_products;
length Libation $13;
input Libation :$13. American_2_Row_Grain American_6_Row_Grain American_Crystal_Grain German_Vienna_Grain Flaked_Barley Light_Dry_Malt_Extract Hallertauer_Hops Kent_Goldings_Hops Tettnanger_Hops Brewing_Labor Demand;
datalines;
Light_Ale 525 . 175 125 75 35 4 . 4 70 15.444
Golden_Ale 400 125 . . . . 3 1 . 72 12.5844
Freedom_Wheat 375 125 . 200 150 45 2 . 2 81 10.8684
Berry_Wheat 350 150 . 175 150 50 2 . 2 83 5.7204
Dark_Ale 450 250 . 50 . 25 8 4 4 75 6.2916
Hearty_Stout 375 225 175 . 75 . . 4 2 96 6.2916
;
run;
data proj.demand;
length Customer $4 Product $13;
input Customer :$4. Product :$13. Month Kegs;
datalines;
BMC Light_Ale 1 1
DBG Light_Ale 1 1
CH Light_Ale 1 1
PS Light_Ale 1 3
PD Light_Ale 1 4
RR Light_Ale 1 2
GM Light_Ale 1 1
WFB Light_Ale 1 2
WFK Light_Ale 1 3
WFM Light_Ale 1 1
WG Light_Ale 1 1
WB Light_Ale 1 8
OSPB Light_Ale 1 51
DBG Light_Ale 2 1
CH Light_Ale 2 1
PS Light_Ale 2 3
PD Light_Ale 2 6
RR Light_Ale 2 2
GM Light_Ale 2 1
WFB Light_Ale 2 2
WFK Light_Ale 2 2
WG Light_Ale 2 1
WB Light_Ale 2 8
OSPB Light_Ale 2 55
BMC Light_Ale 3 1
DBG Light_Ale 3 1
CH Light_Ale 3 1
PS Light_Ale 3 4
PD Light_Ale 3 6
RR Light_Ale 3 2
UP Light_Ale 3 1
WFB Light_Ale 3 2
WFK Light_Ale 3 3
WFM Light_Ale 3 2
WG Light_Ale 3 1
WB Light_Ale 3 8
OSPB Light_Ale 3 61
BMC Light_Ale 4 1
DBG Light_Ale 4 1
CH Light_Ale 4 1
PS Light_Ale 4 4
PD Light_Ale 4 5
RR Light_Ale 4 2
GM Light_Ale 4 1
UP Light_Ale 4 1
WFB Light_Ale 4 2
WFK Light_Ale 4 1
WFM Light_Ale 4 2
WB Light_Ale 4 8
OSPB Light_Ale 4 61
BMC Light_Ale 5 1
DBG Light_Ale 5 1
CH Light_Ale 5 1
PS Light_Ale 5 4
PD Light_Ale 5 6
RR Light_Ale 5 2
GM Light_Ale 5 1
UP Light_Ale 5 1
WFB Light_Ale 5 2
WFK Light_Ale 5 3
WFM Light_Ale 5 2
WG Light_Ale 5 1
WB Light_Ale 5 8
OSPB Light_Ale 5 70
BMC Light_Ale 6 1
DBG Light_Ale 6 1
CH Light_Ale 6 1
PS Light_Ale 6 4
PD Light_Ale 6 6
RR Light_Ale 6 2
GM Light_Ale 6 1
UP Light_Ale 6 1
WFB Light_Ale 6 2
WFK Light_Ale 6 2
WFM Light_Ale 6 2
WG Light_Ale 6 1
WB Light_Ale 6 8
OSPB Light_Ale 6 75
CH Golden_Ale 1 1
PS Golden_Ale 1 6
PD Golden_Ale 1 5
GM Golden_Ale 1 2
HM Golden_Ale 1 2
HEB Golden_Ale 1 2
WFB Golden_Ale 1 1
WFK Golden_Ale 1 2
WFM Golden_Ale 1 1
WB Golden_Ale 1 3
OSPB Golden_Ale 1 50
CH Golden_Ale 2 1
PS Golden_Ale 2 6
PD Golden_Ale 2 5
GM Golden_Ale 2 2
HM Golden_Ale 2 2
HEB Golden_Ale 2 2
WFB Golden_Ale 2 1
WFK Golden_Ale 2 2
WFM Golden_Ale 2 1
WB Golden_Ale 2 3
OSPB Golden_Ale 2 50
CH Golden_Ale 3 1
PS Golden_Ale 3 6
PD Golden_Ale 3 5
GM Golden_Ale 3 2
HM Golden_Ale 3 2
HEB Golden_Ale 3 2
WFB Golden_Ale 3 1
WFK Golden_Ale 3 2
WFM Golden_Ale 3 1
WB Golden_Ale 3 3
OSPB Golden_Ale 3 51
CH Golden_Ale 4 1
PS Golden_Ale 4 6
PD Golden_Ale 4 5
GM Golden_Ale 4 2
HM Golden_Ale 4 2
HEB Golden_Ale 4 2
WFB Golden_Ale 4 1
WFK Golden_Ale 4 2
WFM Golden_Ale 4 1
WB Golden_Ale 4 3
OSPB Golden_Ale 4 50
CH Golden_Ale 5 1
PS Golden_Ale 5 5
PD Golden_Ale 5 5
GM Golden_Ale 5 2
HM Golden_Ale 5 2
HEB Golden_Ale 5 2
WFB Golden_Ale 5 1
WFK Golden_Ale 5 2
WFM Golden_Ale 5 1
WB Golden_Ale 5 3
OSPB Golden_Ale 5 49
CH Golden_Ale 6 1
PS Golden_Ale 6 5
PD Golden_Ale 6 5
GM Golden_Ale 6 2
HM Golden_Ale 6 2
HEB Golden_Ale 6 2
WFB Golden_Ale 6 1
WFK Golden_Ale 6 2
WFM Golden_Ale 6 1
WB Golden_Ale 6 3
OSPB Golden_Ale 6 51
CH Freedom_Wheat 1 1
PS Freedom_Wheat 1 5
PD Freedom_Wheat 1 4
HM Freedom_Wheat 1 2
HEB Freedom_Wheat 1 2
WFB Freedom_Wheat 1 2
WFK Freedom_Wheat 1 2
WFM Freedom_Wheat 1 1
WB Freedom_Wheat 1 3
OSPB Freedom_Wheat 1 45
CH Freedom_Wheat 2 1
PS Freedom_Wheat 2 5
PD Freedom_Wheat 2 4
HM Freedom_Wheat 2 2
HEB Freedom_Wheat 2 2
WFB Freedom_Wheat 2 1
WFK Freedom_Wheat 2 2
WFM Freedom_Wheat 2 1
WB Freedom_Wheat 2 3
OSPB Freedom_Wheat 2 43
CH Freedom_Wheat 3 1
PS Freedom_Wheat 3 5
PD Freedom_Wheat 3 4
HM Freedom_Wheat 3 2
HEB Freedom_Wheat 3 2
WFB Freedom_Wheat 3 1
WFK Freedom_Wheat 3 2
WFM Freedom_Wheat 3 1
WB Freedom_Wheat 3 3
OSPB Freedom_Wheat 3 42
CH Freedom_Wheat 4 1
PS Freedom_Wheat 4 5
PD Freedom_Wheat 4 4
HM Freedom_Wheat 4 2
HEB Freedom_Wheat 4 2
WFB Freedom_Wheat 4 1
WFK Freedom_Wheat 4 2
WFM Freedom_Wheat 4 1
WB Freedom_Wheat 4 3
OSPB Freedom_Wheat 4 44
CH Freedom_Wheat 5 1
PS Freedom_Wheat 5 5
PD Freedom_Wheat 5 4
HM Freedom_Wheat 5 2
HEB Freedom_Wheat 5 2
WFB Freedom_Wheat 5 1
WFK Freedom_Wheat 5 2
WFM Freedom_Wheat 5 1
WB Freedom_Wheat 5 3
OSPB Freedom_Wheat 5 39
CH Freedom_Wheat 6 1
PS Freedom_Wheat 6 5
PD Freedom_Wheat 6 4
HM Freedom_Wheat 6 2
HEB Freedom_Wheat 6 2
WFB Freedom_Wheat 6 1
WFK Freedom_Wheat 6 2
WFM Freedom_Wheat 6 1
WB Freedom_Wheat 6 3
OSPB Freedom_Wheat 6 51
CH Berry_Wheat 1 1
MTI Berry_Wheat 1 2
RR Berry_Wheat 1 1
UP Berry_Wheat 1 2
HEB Berry_Wheat 1 2
WFK Berry_Wheat 1 1
WFM Berry_Wheat 1 1
OSPB Berry_Wheat 1 18
BMC Berry_Wheat 2 1
CH Berry_Wheat 2 1
MTI Berry_Wheat 2 2
PS Berry_Wheat 2 1
PD Berry_Wheat 2 1
RR Berry_Wheat 2 1
UP Berry_Wheat 2 1
HEB Berry_Wheat 2 2
WFB Berry_Wheat 2 1
WFK Berry_Wheat 2 1
WFM Berry_Wheat 2 2
WB Berry_Wheat 2 1
OSPB Berry_Wheat 2 18
CH Berry_Wheat 3 1
MTI Berry_Wheat 3 2
RR Berry_Wheat 3 1
UP Berry_Wheat 3 1
HEB Berry_Wheat 3 2
WFB Berry_Wheat 3 1
WFK Berry_Wheat 3 1
WFM Berry_Wheat 3 1
OSPB Berry_Wheat 3 20
CH Berry_Wheat 4 1
MTI Berry_Wheat 4 2
PD Berry_Wheat 4 1
RR Berry_Wheat 4 1
UP Berry_Wheat 4 1
HEB Berry_Wheat 4 2
WFB Berry_Wheat 4 1
WFK Berry_Wheat 4 1
WFM Berry_Wheat 4 1
WG Berry_Wheat 4 1
OSPB Berry_Wheat 4 23
CH Berry_Wheat 5 1
MTI Berry_Wheat 5 2
RR Berry_Wheat 5 1
UP Berry_Wheat 5 1
HEB Berry_Wheat 5 2
WFB Berry_Wheat 5 1
WFK Berry_Wheat 5 1
WFM Berry_Wheat 5 1
OSPB Berry_Wheat 5 27
CH Berry_Wheat 6 1
MTI Berry_Wheat 6 2
RR Berry_Wheat 6 1
UP Berry_Wheat 6 1
HEB Berry_Wheat 6 2
WFB Berry_Wheat 6 1
WFK Berry_Wheat 6 1
WFM Berry_Wheat 6 1
OSPB Berry_Wheat 6 31
BMC Dark_Ale 1 1
CH Dark_Ale 1 1
MTI Dark_Ale 1 2
HM Dark_Ale 1 1
HEB Dark_Ale 1 2
WFB Dark_Ale 1 1
WFK Dark_Ale 1 1
WFM Dark_Ale 1 1
WG Dark_Ale 1 1
OSPB Dark_Ale 1 31
BMC Dark_Ale 2 1
CH Dark_Ale 2 1
MTI Dark_Ale 2 2
HM Dark_Ale 2 1
UP Dark_Ale 2 1
HEB Dark_Ale 2 2
WFB Dark_Ale 2 1
WFK Dark_Ale 2 1
WFM Dark_Ale 2 2
WG Dark_Ale 2 1
OSPB Dark_Ale 2 30
BMC Dark_Ale 3 1
CH Dark_Ale 3 1
MTI Dark_Ale 3 2
GM Dark_Ale 3 1
HM Dark_Ale 3 2
HEB Dark_Ale 3 2
WFB Dark_Ale 3 1
WFK Dark_Ale 3 1
WFM Dark_Ale 3 1
WG Dark_Ale 3 1
OSPB Dark_Ale 3 27
BMC Dark_Ale 4 1
CH Dark_Ale 4 1
MTI Dark_Ale 4 2
HM Dark_Ale 4 1
HEB Dark_Ale 4 2
WFB Dark_Ale 4 1
WFK Dark_Ale 4 2
WFM Dark_Ale 4 1
WG Dark_Ale 4 1
OSPB Dark_Ale 4 26
BMC Dark_Ale 5 1
CH Dark_Ale 5 1
MTI Dark_Ale 5 2
PS Dark_Ale 5 1
HM Dark_Ale 5 2
HEB Dark_Ale 5 2
WFB Dark_Ale 5 1
WFK Dark_Ale 5 1
WFM Dark_Ale 5 1
WG Dark_Ale 5 1
OSPB Dark_Ale 5 19
BMC Dark_Ale 6 1
CH Dark_Ale 6 1
MTI Dark_Ale 6 2
PS Dark_Ale 6 1
HM Dark_Ale 6 1
HEB Dark_Ale 6 2
WFB Dark_Ale 6 1
WFK Dark_Ale 6 1
WFM Dark_Ale 6 1
WG Dark_Ale 6 1
OSPB Dark_Ale 6 19
DBG Hearty_Stout 1 2
CH Hearty_Stout 1 1
MTI Hearty_Stout 1 2
PS Hearty_Stout 1 1
PD Hearty_Stout 1 2
HM Hearty_Stout 1 1
WFB Hearty_Stout 1 1
WFK Hearty_Stout 1 1
WB Hearty_Stout 1 1
OSPB Hearty_Stout 1 33
DBG Hearty_Stout 2 2
CH Hearty_Stout 2 1
MTI Hearty_Stout 2 2
PS Hearty_Stout 2 2
PD Hearty_Stout 2 1
HM Hearty_Stout 2 1
HEB Hearty_Stout 2 1
WFB Hearty_Stout 2 1
WFK Hearty_Stout 2 1
OSPB Hearty_Stout 2 28
DBG Hearty_Stout 3 2
CH Hearty_Stout 3 1
MTI Hearty_Stout 3 2
PS Hearty_Stout 3 2
PD Hearty_Stout 3 2
HEB Hearty_Stout 3 1
WFB Hearty_Stout 3 1
WFK Hearty_Stout 3 1
WB Hearty_Stout 3 1
OSPB Hearty_Stout 3 25
DBG Hearty_Stout 4 2
CH Hearty_Stout 4 1
MTI Hearty_Stout 4 2
PS Hearty_Stout 4 2
PD Hearty_Stout 4 2
HEB Hearty_Stout 4 1
WFB Hearty_Stout 4 1
WFK Hearty_Stout 4 1
WB Hearty_Stout 4 1
OSPB Hearty_Stout 4 23
DBG Hearty_Stout 5 2
MTI Hearty_Stout 5 2
PS Hearty_Stout 5 2
PD Hearty_Stout 5 2
HEB Hearty_Stout 5 1
WFB Hearty_Stout 5 1
WFK Hearty_Stout 5 1
WB Hearty_Stout 5 1
OSPB Hearty_Stout 5 22
DBG Hearty_Stout 6 2
MTI Hearty_Stout 6 2
PS Hearty_Stout 6 2
PD Hearty_Stout 6 2
HEB Hearty_Stout 6 1
WFB Hearty_Stout 6 1
WFK Hearty_Stout 6 1
WB Hearty_Stout 6 1
OSPB Hearty_Stout 6 22
;
run;
