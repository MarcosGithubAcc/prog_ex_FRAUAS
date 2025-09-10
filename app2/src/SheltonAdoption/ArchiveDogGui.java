package SheltonAdoption;

import db.DBCon;
import main.Initial;

import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.sql.ResultSet;
import java.sql.Statement;

public class ArchiveDogGui extends JFrame{
    private JButton backButton;
    private JButton button1;
    private JTable table1;
    private JButton zurückButton;
    private JPanel windowPanel;
    private JTextField textFieldZuruck;

    Initial in = new Initial();

    public ArchiveDogGui(){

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
        zurückButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                DBCon dbCon = new DBCon();
                String values[] = {
                        textFieldZuruck.getText()
                };
                dbCon.backDog(values);
                JOptionPane.showMessageDialog(null, "Successfully!");
            }
        });
    }

    private void createTable() {
        DBCon dbCon = new DBCon();
        String[] columnNames = {"Id", "Name", "BreedID", "Birthday", "ColorID", "Height", "Weight", "Chi Number", "ShelterID", "Information", "SexID", "StatusID"};
        DefaultTableModel modelUserTable = new DefaultTableModel(columnNames, 0);
        try {
            Statement statement = dbCon.getConnection().createStatement();
            String sqlQuery = "Select * From archive";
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

    public JPanel getWindowsPanel(){
        return windowPanel;
    }
}
