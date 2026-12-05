package crc64b53a6f6c1e1300c1;


public class CellularAssist_CellularWatchCallback
	extends android.net.ConnectivityManager.NetworkCallback
	implements
		mono.android.IGCUserPeer
{

	public CellularAssist_CellularWatchCallback ()
	{
		super ();
		if (getClass () == CellularAssist_CellularWatchCallback.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.CellularAssist+CellularWatchCallback, TaoLive.Phone", "", this, new java.lang.Object[] {  });
		}
	}

	public void onAvailable (android.net.Network p0)
	{
		n_onAvailable (p0);
	}

	private native void n_onAvailable (android.net.Network p0);

	public void onLost (android.net.Network p0)
	{
		n_onLost (p0);
	}

	private native void n_onLost (android.net.Network p0);

	private java.util.ArrayList refList;
	public void monodroidAddReference (java.lang.Object obj)
	{
		if (refList == null)
			refList = new java.util.ArrayList ();
		refList.add (obj);
	}

	public void monodroidClearReferences ()
	{
		if (refList != null)
			refList.clear ();
	}
}
