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

public class Request extends JFrame{
    private JButton backButton;
    private JButton searchButton1;
    private JTextField textField2;
    private JButton searchButton;
    private JTable table1;
    private JPanel windowsPanel;

    Initial in = new Initial();

    public Request(){

        setDefaultCloseOperation(EXIT_ON_CLOSE);
        createTable();
        backButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarAdoptionGui();
            }
        });
        searchButton1.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                String SearchText = textField2.getText();
                UpdateRecherche2(SearchText);
            }
        });
    }

    private void UpdateRecherche2(String SearchText) {
        DBCon dbCon = new DBCon();
        String[] columnNames = {"Request Id", "Dog Id", "Name", "Telephone", "Email", "Information", "Request Date", "Request Status", "Request Comment", "isactive"};
        DefaultTableModel modelUserTable = new DefaultTableModel(columnNames, 0);
        try {
            Connection connection = dbCon.getConnection();
            String sqlQuery = "Select * From user_dog_requests WHERE name LIKE ? OR dogID = ? OR requestID = ?";
            PreparedStatement stmt1 = connection.prepareStatement(sqlQuery);
            stmt1.setString(1,"%" + SearchText + "%");
            stmt1.setString(2, SearchText);
            stmt1.setString(3,SearchText);
            ResultSet rs = stmt1.executeQuery();

            while (rs.next()) {
                String Request_Id = rs.getString("requestID");
                String Dog_Id = rs.getString("dogID");
                String Name = rs.getString("name");
                String Telephone = rs.getString("tel");
                String Email = rs.getString("email");
                String Information = rs.getString("information");
                String Request_Date = rs.getString("requestDate");
                String Request_Status = rs.getString("requestStatus");
                String Request_Comment = rs.getString("requestComment");
                String isactive = rs.getString("isactive");
                String[] data = {Request_Id, Dog_Id, Name, Telephone, Email, Information, Request_Date, Request_Status, Request_Comment, isactive};
                modelUserTable.addRow(data);
            }
            table1.setModel(modelUserTable);
            rs.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void createTable() {
        DBCon dbCon = new DBCon();
        String[] columnNames = {"Request Id", "Dog Id", "Name", "Telephone", "Email", "Information", "Request Date", "Request Status", "Request Comment", "isactive"};
        DefaultTableModel modelUserTable = new DefaultTableModel(columnNames, 0);
        try {
            Statement statement = dbCon.getConnection().createStatement();
            String sqlQuery = "Select * From user_dog_requests";
            ResultSet rs = statement.executeQuery(sqlQuery);
            while (rs.next()) {
                String Request_Id = rs.getString("requestID");
                String Dog_Id = rs.getString("dogID");
                String Name = rs.getString("name");
                String Telephone = rs.getString("tel");
                String Email = rs.getString("email");
                String Information = rs.getString("information");
                String Request_Date = rs.getString("requestDate");
                String Request_Status = rs.getString("requestStatus");
                String Request_Comment = rs.getString("requestComment");
                String isactive = rs.getString("isactive");
                String[] data = {Request_Id, Dog_Id, Name, Telephone, Email, Information, Request_Date, Request_Status, Request_Comment, isactive};
                modelUserTable.addRow(data);
            }
            table1.setModel(modelUserTable);
            rs.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public JPanel getWindowsPanel(){
        return windowsPanel;
    }

}
