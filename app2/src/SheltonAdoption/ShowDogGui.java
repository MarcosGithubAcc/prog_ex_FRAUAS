package SheltonAdoption;

import db.DBCon;
import main.Initial;

import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class ShowDogGui extends JFrame{
    private JButton backButton;
    private JPanel windowspanel;
    private JTextField textField1;
    private JButton searchButton;
    private JButton button1;
    private JTable table1;

    Initial in = new Initial();

    public ShowDogGui(){
        setDefaultCloseOperation(EXIT_ON_CLOSE);
        createTable();
        backButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarAnimalsGui();
            }
        });
        searchButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                String SearchText = textField1.getText();
                UpdateRecherche(SearchText);

            }
        });
    }

    private void createTable() {
        DBCon dbCon = new DBCon();
        String[] columnNames = {"Id", "Name", "BreedID", "Birthday", "ColorID", "Height", "Weight", "Chi Number", "ShelterID", "Information", "SexID", "StatusID"};
        DefaultTableModel modelUserTable = new DefaultTableModel(columnNames, 0);
        try {
            Statement statement = dbCon.getConnection().createStatement();
            String sqlQuery = "Select * From dog";
            ResultSet rs = statement.executeQuery(sqlQuery);
            while (rs.next()) {
                String id = rs.getString("dogID");
                String name = rs.getString("name");
                String breedID = dbCon.getBreed(rs.getInt("breedID"));
                String birthDate = rs.getString("birthDate");
                String colorID = dbCon.getColor( rs.getInt("colorID"));
                String height = rs.getString("height");
                String weight = rs.getString("weight");
                String chiNr = rs.getString("chipNr");
                String shelterID = rs.getString("shelterID");
                String information = rs.getString("information");
                String sexID = dbCon.getSex(rs.getInt("sexID"));
                String statusID = dbCon.getStatus(rs.getInt("statusID"));
                String[] data = {id, name, breedID, birthDate, colorID, height, weight, chiNr, shelterID, information, sexID, statusID};
                modelUserTable.addRow(data);
            }
            table1.setModel(modelUserTable);
            rs.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

    }

    private void UpdateRecherche(String SearchText) {
        DBCon dbCon = new DBCon();
        String[] columnNames = {"Id", "Name", "BreedID", "Birthday", "ColorID", "Height", "Weight", "Chi Number", "ShelterID", "Information", "SexID", "StatusID"};
        DefaultTableModel modelUserTable = new DefaultTableModel(columnNames, 0);
        try {
            Connection connection = dbCon.getConnection();
            String sqlQuery = "Select * From dog WHERE name LIKE ? OR dogID = ? OR chipNr = ?";
            PreparedStatement stmt1 = connection.prepareStatement(sqlQuery);
            stmt1.setString(1,"%" + SearchText + "%");
            stmt1.setString(2, SearchText);
            stmt1.setString(3,SearchText);
            ResultSet rs = stmt1.executeQuery();
            while (rs.next()) {
                String id = rs.getString("dogID");
                String name = rs.getString("name");
                String breedID = dbCon.getBreed(rs.getInt("breedID"));
                String birthDate = rs.getString("birthDate");
                String colorID = dbCon.getColor( rs.getInt("colorID"));
                String height = rs.getString("height");
                String weight = rs.getString("weight");
                String chiNr = rs.getString("chipNr");
                String shelterID = rs.getString("shelterID");
                String information = rs.getString("information");
                String sexID = dbCon.getSex(rs.getInt("sexID"));
                String statusID = dbCon.getStatus(rs.getInt("statusID"));
                String[] data = {id, name, breedID, birthDate, colorID, height, weight, chiNr, shelterID, information, sexID, statusID};
                modelUserTable.addRow(data);
            }
            table1.setModel(modelUserTable);
            rs.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

    }

    public JPanel getWindowsPanel(){
        return windowspanel;
    }
}
