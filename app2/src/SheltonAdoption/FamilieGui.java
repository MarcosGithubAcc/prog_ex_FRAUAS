package SheltonAdoption;

import db.DBCon;
import main.Initial;

import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.sql.ResultSet;
import java.sql.Statement;

public class FamilieGui extends JFrame{
    private JPanel windowsPanel;
    private JButton backButton;
    private JButton searchButton;
    private JTextField textField1;
    private JButton allUserButton;
    private JTable table1;
    Initial in = new Initial();

    public FamilieGui() {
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
    }

    private void createTable() {
        DBCon dbCon = new DBCon();
        String[] columnNames = {"Id", "Name", "Lastname", "Email", "Street", "Plz", "Contact"};
        DefaultTableModel modelUserTable = new DefaultTableModel(columnNames, 0);
        try {
            Statement statement = dbCon.getConnection().createStatement();
            String sqlQuery = "Select * From users";
            ResultSet rs = statement.executeQuery(sqlQuery);
            while (rs.next()) {
                String id = rs.getString("id");
                String name = rs.getString("name");
                String lastname = rs.getString("lastname");
                String email = rs.getString("email");
                String street = rs.getString("street");
                String plz = rs.getString("plz");
                String contact = rs.getString("phone");
                String[] data = {id, name, lastname, email, street, plz, contact };
                modelUserTable.addRow(data);
            }
            table1.setModel(modelUserTable);
            rs.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

    }

    public JPanel getWindowPanel(){
        return windowsPanel;
    }
}
