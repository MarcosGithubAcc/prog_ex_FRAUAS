package SheltonAdoption;

import db.DBCon;
import main.Initial;

import javax.swing.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class UpdateDogGui extends JFrame{
    private JPanel windowPanel;
    private JButton backButton;
    private JButton button1;
    private JButton updateButton;
    private JTextField textFieldId;
    private JComboBox comboBoxStatus;

    Initial in = new Initial();

    public UpdateDogGui() {
        setDefaultCloseOperation(EXIT_ON_CLOSE);
        backButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarAnimalsGui();
                ;
            }
        });
        updateButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                DBCon dbCon = new DBCon();
                String values[] = {
                        textFieldId.getText(),
                        comboBoxStatus.getSelectedItem().toString()
                };
                dbCon.updateDog(values);
                JOptionPane.showMessageDialog(null, "Dog Updated Successfully!");
                clearInput();
            }
        });
    }
    private void clearInput(){
        textFieldId.setText("");
        comboBoxStatus.setSelectedItem("");
    }
    public JPanel getWindowsPanel(){
        return windowPanel;
    }
}
