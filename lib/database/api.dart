class Api {
  static const String serverIp = "http://192.168.1.11:8000";
  static const String apinative = "http://192.168.1.11";
 

  static const String urlLogin = "$serverIp/api/login";

  static const String urlToolman ="$serverIp/api/toolman";
  static const String urlRegister = "$serverIp/api/store";
  static const String Inventory = "$serverIp/api/inventory";
  static const String InventoryPengajuan = "$serverIp/api/pengajuan";
  static const String InventoryDipinjam = "$serverIp/api/dipinjam";
  static const String InventorySelesai = "$serverIp/api/riwayat";
  static const String updateBarang = "$serverIp/api/store/barang";
  static const String updateBarangUn = "$serverIp/api/store/barangUn";
  static const String lmao = "$serverIp/api/user";
  
 static const String baseUrl = "$serverIp/api/inventory";
//   static const String urlListInventory = "$baseUrl";
// static const String urlListInventoryDetail = "$baseUrl/list-inventory-detail";
// static const String urlTotalItems = "$baseUrl/total-items";
// static const String urlEditInventoryDetail = "$baseUrl"; // Assuming PUT request with ID appended
// static const String urlDeleteInventoryDetail = "$baseUrl/delete-list";
// static const String urlDeleteItem = "$baseUrl"; // Assuming DELETE request with ID appended
// static const String addItem = "$baseUrl";
  static const String urlListInventory = baseUrl;
  static const String urlListInventoryDetail = "$baseUrl/list-inventory-detail";
  static const String urlTotalItems = "$baseUrl/total-items";
  static const String urlEditInventoryDetail = baseUrl; // Assuming PUT request with ID appended
  static const String urlDeleteInventoryDetail = "$baseUrl/delete-list";
  static const String urlDeleteItem = baseUrl; // Assuming DELETE request with ID appended
  static const String addItem = baseUrl;

  static String getEditInventoryDetailUrl(String id) {
    return "$urlEditInventoryDetail/$id";
  }

  static String getDeleteItemUrl(String id) {
    return "$urlDeleteItem/$id";
  }
}

  