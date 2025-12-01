//
//  OnePieceTableViewController.swift
//  OnePieceList
//
//  Created by Мади Темешев on 30.11.2025.
//

import UIKit
import Alamofire
import SwiftyJSON
import SVProgressHUD

class OnePieceTableViewController: UITableViewController, UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        let searchText = searchController.searchBar.text!.lowercased()
           
           filteredCharacters = arrayofCharacters.filter { character in
               return character.name.lowercased().contains(searchText)
           }
           
           tableView.reloadData()
    }
    
    var arrayofCharacters = [Characters]()
    var filteredCharacters = [Characters]()
    var isFiltering: Bool {
        let searchBarText = navigationItem.searchController?.searchBar.text ?? ""
        return !searchBarText.isEmpty
    }


    override func viewDidLoad() {
        super.viewDidLoad()

        // Uncomment the following line to preserve selection between presentations
        // self.clearsSelectionOnViewWillAppear = false

        // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
        // self.navigationItem.rightBarButtonItem = self.editButtonItem
        let searchController = UISearchController(searchResultsController: nil)
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Search characters name"
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        fetchData()
    }
    
    
    func fetchData() {
        SVProgressHUD.show()
        AF.request("https://api.api-onepiece.com/v2/characters/en", method: .get).responseData {response in
            SVProgressHUD.dismiss()
            if response.response?.statusCode == 200 {
                guard let data = response.data else {return}
                guard let json = try? JSON(data: data) else {return}
                guard let array = json.array else {return}
                let limitedArray = Array(array.prefix(30))
// В api нельзя было установить лимит поэтому поставил лимит по массиву
                for item in limitedArray{
                    print(item)
                    print("hello")
                    
                    let person = Characters(json: item)
                    self.arrayofCharacters.append(person)
                }
                self.tableView.reloadData()
            }
        }
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 325
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return isFiltering ? filteredCharacters.count : arrayofCharacters.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as! OnePieceTableViewCell

        // Configure the cell...
        let person = isFiltering ? filteredCharacters[indexPath.row] : arrayofCharacters[indexPath.row]
            cell.setData(person: person)
        //cell.setData(person: arrayofCharacters[indexPath.row])

        return cell
    }
    

    /*
    // Override to support conditional editing of the table view.
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        return true
    }
    */

    /*
    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // Delete the row from the data source
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }    
    }
    */

    /*
    // Override to support rearranging the table view.
    override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {

    }
    */

    /*
    // Override to support conditional rearranging of the table view.
    override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the item to be re-orderable.
        return true
    }
    */

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
