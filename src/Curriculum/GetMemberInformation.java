package Curriculum;

import java.sql.*;
import java.util.*;

public class GetMemberInformation {

    public static MemberBean getMemberInformation(int userId) {
        MemberBean member = null;
        List<AddressBean> addressList = new ArrayList<>();

        String memberQuery = "SELECT m.nickname, m.avatar, m.birthday, m.gender FROM members m WHERE m.user_id = ?";
        String addressQuery = "SELECT a.name, a.phone_number, a.address FROM addresses a WHERE a.user_id = ?";

        try  {
            Connection conn = GetConnection.getConnection();
            PreparedStatement memberStmt = conn.prepareStatement(memberQuery);
            PreparedStatement addressStmt = conn.prepareStatement(addressQuery);
            // 获取用户信息
            memberStmt.setInt(1, userId);
            try (ResultSet memberResultSet = memberStmt.executeQuery()) {
                if (memberResultSet.next()) {
                    member = new MemberBean();
                    member.setNickname(memberResultSet.getString("nickname"));
                    member.setAvatar(memberResultSet.getString("avatar"));
                    member.setBirthday(memberResultSet.getDate("birthday"));
                    member.setGender(memberResultSet.getString("gender"));
                }
            }

            // 获取用户地址信息
            addressStmt.setInt(1, userId);
            try (ResultSet addressResultSet = addressStmt.executeQuery()) {
                while (addressResultSet.next()) {
                    AddressBean address = new AddressBean(
                            addressResultSet.getString("name"),
                            addressResultSet.getString("phone_number"),
                            addressResultSet.getString("address")
                    );
                    addressList.add(address);
                }
            }

            // 将地址信息设置到 MemberBean 中
            if (member != null) {
                member.setAddresses(addressList);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return member;
    }
}

