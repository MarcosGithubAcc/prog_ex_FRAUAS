package SheltonAdoption;

import db.DBCon;
import main.Initial;

import javax.swing.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class AddHundGui extends JFrame{
    private JButton backButton;
    private JPanel windowPanel;
    private JTextField textFieldName;
    private JTextField textFieldBirthday;
    private JTextField textFieldHeight;
    private JTextField textFieldWeight;
    private JTextField textFieldChip;
    private JTextField textFieldInfo;
    private JButton addButton;
    private JComboBox comboBox1;
    private JComboBox comboBox2;
    private JLabel ButtonColourID;
    private JComboBox comboBox3;
    private JComboBox comboBox4;
    private JComboBox comboBox5;
    private JTextField textFieldId;

    Initial in = new Initial();

    public AddHundGui(){

        setDefaultCloseOperation(EXIT_ON_CLOSE);

        backButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarAnimalsGui();
            }
        });

        addButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                DBCon dbCon = new DBCon();
                String values[] = {
                        textFieldName.getText(),
                        comboBox1.getSelectedItem().toString(),
                        textFieldBirthday.getText(),
                        comboBox2.getSelectedItem().toString(),
                        textFieldHeight.getText(),
                        textFieldWeight.getText(),
                        textFieldChip.getText(),
                        comboBox5.getSelectedItem().toString(),
                        textFieldInfo.getText(),
                        comboBox3.getSelectedItem().toString(),
                        comboBox4.getSelectedItem().toString(),
                        textFieldId.getText()
                };

                try {
                    dbCon.insertDog(values);
                    JOptionPane.showMessageDialog(null, "Dog Added Successfully!");
                } catch (Exception ex) {
                    System.out.println(ex);
                    JOptionPane.showMessageDialog(null, "Error!");
                }finally {
                    clearInput();
                }

            }

        });
    }


    private void clearInput(){
        textFieldId.setText("");
        textFieldName.setText("");
        comboBox1.setSelectedItem("");
        textFieldBirthday.setText("");
        comboBox2.setSelectedItem("");
        textFieldHeight.setText("");
        textFieldWeight.setText("");
        textFieldChip.setText("");
        comboBox5.setSelectedItem("");
        textFieldInfo.setText("");
        comboBox3.setSelectedItem("");
        comboBox4.setSelectedItem("");
    }


    public JPanel getWindowsPanel(){
        return windowPanel;
    }
}
