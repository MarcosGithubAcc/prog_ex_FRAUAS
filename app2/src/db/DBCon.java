package db;

import javax.swing.table.DefaultTableModel;
import java.sql.*;

/**
 * Database Connection Class with various methods to get data in form of tables and insert data into the database.
 */
public class DBCon {

    //  Vars
    Connection connection = null;
    private DefaultTableModel searchFamilie;

    /**
     * Constructor with connection executed with creation of an object
     */
    public DBCon() {
        createConnection();
    }


    /**
     * Creates a connection to the database
     * Will be closed after every function from DBCon.
     * You have to use createConnection(), if you want to execute more than one methode use for an object.
     */
    public void createConnection() {

        try {
            //  Insert username(normally root) and password(set at MySQL installation) in Connection
            connection = DriverManager.getConnection("jdbc:mysql://85.215.55.219:3306/shelter", "dbconnect", "2p3@q1NS");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }


    /*
     *  SQL DML methods
     */

    /**
     * Executes a general insert, delete or change into the database
     *
     * @param inputSQL a string with a sql query
     */
    public void sqlExecute(String inputSQL) {
        Statement statement = null;
        try {
            statement = connection.createStatement();
            boolean resultSet = statement.execute(inputSQL);
        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            if (statement != null) {
                try {
                    statement.close();
                } catch (SQLException se) {
                    se.printStackTrace();
                }
            }
        }
    }

    /**
     * Executes a SQL query and returns a ResultSet
     *
     * @param sql a string with the sql query
     * @return ResultSet returns a ResultSet with values
     */
    public ResultSet executeQuery(String sql) {
        Statement stmt = null;
        try {
            stmt = connection.createStatement();
            return stmt.executeQuery(sql);
        } catch (SQLException se) {
            se.printStackTrace();
        }
        return null;
    }


    /**
     *   Gets Login credentials and returns if admin gui or user gui as an int:
     *  - 1 if the User exit in the DB
     *  - 0 if User not exit in the DB
     * @param username the username of the user from the PhpMyAdmin database
     * @param password the input of text flied entered value
     * @return returns the mode for the gui as an int
     */


    public int getUserMode(String username, String password) {
        int isUser = 0;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        try {
            String sqlQuery = "SELECT * FROM logins WHERE userName= ? AND password = ?";
            stmt = connection.prepareStatement(sqlQuery);
            stmt.setString(1, username);
            stmt.setString(2, password);
            rs = stmt.executeQuery();
            if (rs.next()){
                isUser = 1;

            }

        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                System.out.println("c'est lui l'enemie");
                e.printStackTrace();
            }
        }
        return isUser;
    }


    /**
     * Inserts User into database.
     *
     * @param values a string array with the in the input fields entered values
     * @return int returns the primary keys value from the mysql database
     */
    public int insertUser(String[] values) {
        PreparedStatement stmt1 = null;
        int generatedKey = -1;
        try {
            // Disable auto-commit mode
            connection.setAutoCommit(false);

            String userSQL = "INSERT INTO User (firstname, lastname, isLibrarian, password) VALUES ( ?, ?, ?, ?)";
            stmt1 = connection.prepareStatement(userSQL, Statement.RETURN_GENERATED_KEYS);
            stmt1.setString(1, values[0]);
            stmt1.setString(2, values[1]);
            if (values[2].equals("Administrator")) {
                stmt1.setInt(3, 1);
            } else {
                stmt1.setInt(3, 0);
            }
            stmt1.setString(4, values[3]);
            stmt1.executeUpdate();
            connection.commit();

            ResultSet generatedKeys = stmt1.getGeneratedKeys();
            if (generatedKeys.next()) {
                generatedKey = generatedKeys.getInt(1);
            }
        } catch (SQLException se) {
            se.printStackTrace();
            // If there is an error, rollback the transaction
            try {
                connection.rollback();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        } finally {
            try {
                if (stmt1 != null) stmt1.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
            return generatedKey;
        }
    }


    /**
     * Inserts Book into database with author and genre.
     *
     * @param values a string array with the in the input fields entered values
     */
    public void insertDog(String[] values) {
        PreparedStatement stmt1 = null;
        try {
            // Disable auto-commit mode
            connection.setAutoCommit(false);

            //  Book table
            String dogSQL = "INSERT INTO dog (name, breedID, birthDate, colorID, height, weight, chipNr, shelterID, information, sexID, statusID, dogID) " +
                    "VALUES (?, (SELECT id FROM breed WHERE name = ?), ?, (SELECT id FROM color WHERE name = ?), ?, ?, ?, ?, ?, (SELECT id FROM sex WHERE name = ?), (SELECT id FROM status WHERE status = ?), ? )";

            stmt1 = connection.prepareStatement(dogSQL);
            stmt1.setString(1, values[0]);
            stmt1.setString(2, values[1]);
            stmt1.setDate(3, Date.valueOf(values[2]));
            stmt1.setString(4, values[3]);
            stmt1.setFloat(5, Float.parseFloat(values[4]));
            stmt1.setFloat(6, Float.parseFloat(values[5]));
            stmt1.setInt(7, Integer.parseInt(values[6]));
            stmt1.setInt(8, Integer.parseInt(values[7]));
            stmt1.setString(9, values[8]);
            stmt1.setString(10, values[9]);
            stmt1.setString(11, values[10]);
            stmt1.setString(12, values[11]);
            stmt1.executeUpdate();


            connection.commit();
        } catch (SQLException se) {
            se.printStackTrace();

            // If there is an error, rollback the transaction
            try {
                connection.rollback();
            } catch (SQLException e) {
                e.printStackTrace();
            }

        } finally {
            try {
                if (stmt1 != null) stmt1.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    /*
     *       Edit Dog
     */

    public void editDog(String[] values) {
        PreparedStatement stmt1 = null;
        try {
            // Disable auto-commit mode
            connection.setAutoCommit(false);

            //  Book table
            String dogSQL = "UPDATE dog SET name = ?, chipNr = ?, weight = ? WHERE dogID = ?";


            stmt1 = connection.prepareStatement(dogSQL);
            stmt1.setString(4, values[0]);
            stmt1.setString(1, values[1]);
            stmt1.setString(2, values[2]);
            stmt1.setString(3, values[3]);
            stmt1.executeUpdate();


            connection.commit();
        } catch (SQLException se) {
            se.printStackTrace();

            // If there is an error, rollback the transaction
            try {
                connection.rollback();
            } catch (SQLException e) {
                e.printStackTrace();
            }

        } finally {
            try {
                if (stmt1 != null) stmt1.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    // Update the Status of the Dog

    public void updateDog(String[] values) {
        PreparedStatement stmt1 = null;
        PreparedStatement stmt2 = null;
        try {
            // Disable auto-commit mode
            connection.setAutoCommit(false);

            //  Book table
            String dogSQL = "UPDATE dog SET statusID = ? WHERE dogID = ?";


            stmt1 = connection.prepareStatement(dogSQL);
            stmt2 = connection.prepareStatement("SELECT id FROM status WHERE status = ?");
            stmt2.setString(1, values[1]);
            ResultSet rs = stmt2.executeQuery();
            if (rs.next()){
                stmt1.setString(2, values[0]);
                stmt1.setString(1, rs.getString("id"));
            }

            stmt1.executeUpdate();


            connection.commit();
        } catch (SQLException se) {
            se.printStackTrace();

            // If there is an error, rollback the transaction
            try {
                connection.rollback();
            } catch (SQLException e) {
                e.printStackTrace();
            }

        } finally {
            try {
                if (stmt1 != null) stmt1.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }


    // Delete a Dog

    public void deleteDog(String[] values) {
        PreparedStatement stmt1 = null;
        PreparedStatement stmt2 = null;
        PreparedStatement stmt3 = null;
        try {
            // Disable auto-commit mode
            connection.setAutoCommit(false);

            //  Book table
            String dogSQL = "SELECT * FROM dog WHERE dogID = ?";


            stmt1 = connection.prepareStatement(dogSQL);
            stmt1.setString(1, values[0]);
            ResultSet rs = stmt1.executeQuery();

            if (rs.next()){
                String archiveSQL = "INSERT INTO archive (name, breedID, birthDate, colorID, height, weight, chipNr, shelterID, information, sexID, statusID, dogID) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ? )";

                stmt2 = connection.prepareStatement(archiveSQL);

                stmt2.setString(1, rs.getString("name"));
                stmt2.setString(2, rs.getString("breedID"));
                stmt2.setString(3, rs.getString("birthDate"));
                stmt2.setString(4, rs.getString("colorID"));
                stmt2.setString(5, rs.getString("height"));
                stmt2.setString(6, rs.getString("weight"));
                stmt2.setString(7, rs.getString("chipNr"));
                stmt2.setString(8, rs.getString("shelterID"));
                stmt2.setString(9, rs.getString("information"));
                stmt2.setString(10, rs.getString("sexID"));
                stmt2.setString(11, rs.getString("statusID"));
                stmt2.setString(12, rs.getString("dogID"));

                stmt2.executeUpdate();

                String deleteSQL = "DELETE FROM dog WHERE dogID = ?";
                stmt3 = connection.prepareStatement(deleteSQL);
                stmt3.setString(1, values[0]);
                stmt3.executeUpdate();

            }

            //stmt1.executeUpdate();


            connection.commit();
        } catch (SQLException se) {
            se.printStackTrace();

            // If there is an error, rollback the transaction
            try {
                connection.rollback();
            } catch (SQLException e) {
                e.printStackTrace();
            }

        } finally {
            try {
                if (stmt1 != null) stmt1.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    // GO back in the table Dog

    public void backDog(String[] values) {
        PreparedStatement stmt1 = null;
        PreparedStatement stmt2 = null;
        PreparedStatement stmt3 = null;
        try {
            // Disable auto-commit mode
            connection.setAutoCommit(false);

            //  Book table
            String dogSQL = "SELECT * FROM archive WHERE dogID = ?";


            stmt1 = connection.prepareStatement(dogSQL);
            stmt1.setString(1, values[0]);
            ResultSet rs = stmt1.executeQuery();

            if (rs.next()){
                String archiveSQL = "INSERT INTO dog (name, breedID, birthDate, colorID, height, weight, chipNr, shelterID, information, sexID, statusID, dogID) " +
                        "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ? )";

                stmt2 = connection.prepareStatement(archiveSQL);

                stmt2.setString(1, rs.getString("name"));
                stmt2.setString(2, rs.getString("breedID"));
                stmt2.setString(3, rs.getString("birthDate"));
                stmt2.setString(4, rs.getString("colorID"));
                stmt2.setString(5, rs.getString("height"));
                stmt2.setString(6, rs.getString("weight"));
                stmt2.setString(7, rs.getString("chipNr"));
                stmt2.setString(8, rs.getString("shelterID"));
                stmt2.setString(9, rs.getString("information"));
                stmt2.setString(10, rs.getString("sexID"));
                stmt2.setString(11, rs.getString("statusID"));
                stmt2.setString(12, rs.getString("dogID"));

                stmt2.executeUpdate();

                String deleteSQL = "DELETE FROM archive WHERE dogID = ?";
                stmt3 = connection.prepareStatement(deleteSQL);
                stmt3.setString(1, values[0]);
                stmt3.executeUpdate();

            }

            //stmt1.executeUpdate();


            connection.commit();
        } catch (SQLException se) {
            se.printStackTrace();

            // If there is an error, rollback the transaction
            try {
                connection.rollback();
            } catch (SQLException e) {
                e.printStackTrace();
            }

        } finally {
            try {
                if (stmt1 != null) stmt1.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }


    /*
     *       Getter methods
     */

    /**
     * Method to get the right genre as a String
     *
     * @param  breedID ID of the genre in the mysql database
     * @return Genre as a string
     */
    public String getBreed(int breedID) {
        String sqlInput = "Select name FROM breed WHERE id = " + breedID + ";";
        String name = null;
        Statement stmt = null;
        ResultSet rs = null;
        try {
            stmt = connection.createStatement();
            rs = stmt.executeQuery(sqlInput);
            while (rs.next()) name = rs.getString("name");
            rs.close();
        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (rs != null) rs.close();
            } catch (SQLException se) {
                se.printStackTrace();
            }
            return name;
        }
    }

    public String getColor(int colorID) {
        String sqlInput = "Select name FROM color WHERE id = " + colorID + ";";
        String name = null;
        Statement stmt = null;
        ResultSet rs = null;
        try {
            stmt = connection.createStatement();
            rs = stmt.executeQuery(sqlInput);
            while (rs.next()) name = rs.getString("name");
            rs.close();
        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (rs != null) rs.close();
            } catch (SQLException se) {
                se.printStackTrace();
            }
            return name;
        }
    }

    public String getSex(int sexID) {
        String sqlInput = "Select name FROM sex WHERE id = " + sexID + ";";
        String name = null;
        Statement stmt = null;
        ResultSet rs = null;
        try {
            stmt = connection.createStatement();
            rs = stmt.executeQuery(sqlInput);
            while (rs.next()) name = rs.getString("name");
            rs.close();
        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (rs != null) rs.close();
            } catch (SQLException se) {
                se.printStackTrace();
            }
            return name;
        }
    }

    public String getStatus(int statusID) {
        String sqlInput = "Select status FROM status WHERE id = " + statusID + ";";
        String status = null;
        Statement stmt = null;
        ResultSet rs = null;
        try {
            stmt = connection.createStatement();
            rs = stmt.executeQuery(sqlInput);
            while (rs.next()) status = rs.getString("status");
            rs.close();
        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (rs != null) rs.close();
            } catch (SQLException se) {
                se.printStackTrace();
            }
            return status;
        }
    }

    /**
     * Gets database connection
     *
     * @return A Connection for the database
     */
    //  Connection getter
    public Connection getConnection() {
        return this.connection;
    }


}