package net.java.model;

public class Responsable {
	private int idcr;
	private int idc;
	private int idu;
	private String managerName;
	private String clubName;
	private int memberCount;
	private int eventCount;

	public Responsable() {
	}

	public Responsable(int idcr, int idc, int idu) {
		this.idcr = idcr;
		this.idc = idc;
		this.idu = idu;
	}

	public int getIdcr() {
		return idcr;
	}

	public void setIdcr(int idcr) {
		this.idcr = idcr;
	}

	public int getIdc() {
		return idc;
	}

	public void setIdc(int idc) {
		this.idc = idc;
	}

	public int getIdu() {
		return idu;
	}

	public void setIdu(int idu) {
		this.idu = idu;
	}

	public String getManagerName() {
		return managerName;
	}

	public void setManagerName(String managerName) {
		this.managerName = managerName;
	}

	public String getClubName() {
		return clubName;
	}

	public void setClubName(String clubName) {
		this.clubName = clubName;
	}

	public int getMemberCount() {
		return memberCount;
	}

	public void setMemberCount(int memberCount) {
		this.memberCount = memberCount;
	}

	public int getEventCount() {
		return eventCount;
	}

	public void setEventCount(int eventCount) {
		this.eventCount = eventCount;
	}

	@Override
	public String toString() {
	    return "idcr=" + idcr + ", idc=" + idc + ", idu=" + idu;
	}
}
