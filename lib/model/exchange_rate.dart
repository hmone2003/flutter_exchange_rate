// // To parse this JSON data, do
// //
// //     final exchangeRate = exchangeRateFromJson(jsonString);

// import 'dart:convert';

// ExchangeRate exchangeRateFromJson(String str) =>
//     ExchangeRate.fromJson(json.decode(str));

// String exchangeRateToJson(ExchangeRate data) => json.encode(data.toJson());

// class ExchangeRate {
//   String info;
//   String description;
//   String timestamp;
//   Rates rates;

//   ExchangeRate({
//     required this.info,
//     required this.description,
//     required this.timestamp,
//     required this.rates,
//   });

//   factory ExchangeRate.fromJson(Map<String, dynamic> json) => ExchangeRate(
//     info: json["info"],
//     description: json["description"],
//     timestamp: json["timestamp"],
//     rates: Rates.fromJson(json["rates"]),
//   );

//   Map<String, dynamic> toJson() => {
//     "info": info,
//     "description": description,
//     "timestamp": timestamp,
//     "rates": rates.toJson(),
//   };
// }

// class Rates {
//   String usd;
//   String cny;
//   String chf;
//   String kes;
//   String thb;
//   String pkr;
//   String egp;
//   String bdt;
//   String sar;
//   String lak;
//   String khr;
//   String sgd;
//   String idr;
//   String lkr;
//   String nzd;
//   String czk;
//   String jpy;
//   String php;
//   String krw;
//   String vnd;
//   String hkd;
//   String brl;
//   String rsd;
//   String myr;
//   String cad;
//   String gbp;
//   String ils;
//   String sek;
//   String nok;
//   String dkk;
//   String aud;
//   String rub;
//   String kwd;
//   String eur;
//   String inr;
//   String bnd;
//   String zar;
//   String npr;

//   Rates({
//     required this.usd,
//     required this.cny,
//     required this.chf,
//     required this.kes,
//     required this.thb,
//     required this.pkr,
//     required this.egp,
//     required this.bdt,
//     required this.sar,
//     required this.lak,
//     required this.khr,
//     required this.sgd,
//     required this.idr,
//     required this.lkr,
//     required this.nzd,
//     required this.czk,
//     required this.jpy,
//     required this.php,
//     required this.krw,
//     required this.vnd,
//     required this.hkd,
//     required this.brl,
//     required this.rsd,
//     required this.myr,
//     required this.cad,
//     required this.gbp,
//     required this.ils,
//     required this.sek,
//     required this.nok,
//     required this.dkk,
//     required this.aud,
//     required this.rub,
//     required this.kwd,
//     required this.eur,
//     required this.inr,
//     required this.bnd,
//     required this.zar,
//     required this.npr,
//   });

//   factory Rates.fromJson(Map<String, dynamic> json) => Rates(
//     usd: json["USD"],
//     cny: json["CNY"],
//     chf: json["CHF"],
//     kes: json["KES"],
//     thb: json["THB"],
//     pkr: json["PKR"],
//     egp: json["EGP"],
//     bdt: json["BDT"],
//     sar: json["SAR"],
//     lak: json["LAK"],
//     khr: json["KHR"],
//     sgd: json["SGD"],
//     idr: json["IDR"],
//     lkr: json["LKR"],
//     nzd: json["NZD"],
//     czk: json["CZK"],
//     jpy: json["JPY"],
//     php: json["PHP"],
//     krw: json["KRW"],
//     vnd: json["VND"],
//     hkd: json["HKD"],
//     brl: json["BRL"],
//     rsd: json["RSD"],
//     myr: json["MYR"],
//     cad: json["CAD"],
//     gbp: json["GBP"],
//     ils: json["ILS"],
//     sek: json["SEK"],
//     nok: json["NOK"],
//     dkk: json["DKK"],
//     aud: json["AUD"],
//     rub: json["RUB"],
//     kwd: json["KWD"],
//     eur: json["EUR"],
//     inr: json["INR"],
//     bnd: json["BND"],
//     zar: json["ZAR"],
//     npr: json["NPR"],
//   );

//   Map<String, dynamic> toJson() => {
//     "USD": usd,
//     "CNY": cny,
//     "CHF": chf,
//     "KES": kes,
//     "THB": thb,
//     "PKR": pkr,
//     "EGP": egp,
//     "BDT": bdt,
//     "SAR": sar,
//     "LAK": lak,
//     "KHR": khr,
//     "SGD": sgd,
//     "IDR": idr,
//     "LKR": lkr,
//     "NZD": nzd,
//     "CZK": czk,
//     "JPY": jpy,
//     "PHP": php,
//     "KRW": krw,
//     "VND": vnd,
//     "HKD": hkd,
//     "BRL": brl,
//     "RSD": rsd,
//     "MYR": myr,
//     "CAD": cad,
//     "GBP": gbp,
//     "ILS": ils,
//     "SEK": sek,
//     "NOK": nok,
//     "DKK": dkk,
//     "AUD": aud,
//     "RUB": rub,
//     "KWD": kwd,
//     "EUR": eur,
//     "INR": inr,
//     "BND": bnd,
//     "ZAR": zar,
//     "NPR": npr,
//   };
// }
// To parse this JSON data, do
//
//     final exchangeRate = exchangeRateFromJson(jsonString);

import 'dart:convert';

ExchangeRate exchangeRateFromJson(String str) =>
    ExchangeRate.fromJson(json.decode(str));

String exchangeRateToJson(ExchangeRate data) => json.encode(data.toJson());

class ExchangeRate {
  String info;
  String description;
  String timestamp;
  Map<String, String> rates;

  ExchangeRate({
    required this.info,
    required this.description,
    required this.timestamp,
    required this.rates,
  });

  factory ExchangeRate.fromJson(Map<String, dynamic> json) => ExchangeRate(
    info: json["info"],
    description: json["description"],
    timestamp: json["timestamp"],
    rates: Map<String, String>.from(json["rates"]),
  );

  Map<String, dynamic> toJson() => {
    "info": info,
    "description": description,
    "timestamp": timestamp,
    "rates": rates,
  };
}
