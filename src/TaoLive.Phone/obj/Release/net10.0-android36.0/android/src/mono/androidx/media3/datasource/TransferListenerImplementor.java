package mono.androidx.media3.datasource;


public class TransferListenerImplementor
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.media3.datasource.TransferListener
{

	public TransferListenerImplementor ()
	{
		super ();
		if (getClass () == TransferListenerImplementor.class) {
			mono.android.TypeManager.Activate ("AndroidX.Media3.DataSource.ITransferListenerImplementor, Xamarin.AndroidX.Media3.DataSource", "", this, new java.lang.Object[] {  });
		}
	}

	public void onBytesTransferred (androidx.media3.datasource.DataSource p0, androidx.media3.datasource.DataSpec p1, boolean p2, int p3)
	{
		n_onBytesTransferred (p0, p1, p2, p3);
	}

	private native void n_onBytesTransferred (androidx.media3.datasource.DataSource p0, androidx.media3.datasource.DataSpec p1, boolean p2, int p3);

	public void onTransferEnd (androidx.media3.datasource.DataSource p0, androidx.media3.datasource.DataSpec p1, boolean p2)
	{
		n_onTransferEnd (p0, p1, p2);
	}

	private native void n_onTransferEnd (androidx.media3.datasource.DataSource p0, androidx.media3.datasource.DataSpec p1, boolean p2);

	public void onTransferInitializing (androidx.media3.datasource.DataSource p0, androidx.media3.datasource.DataSpec p1, boolean p2)
	{
		n_onTransferInitializing (p0, p1, p2);
	}

	private native void n_onTransferInitializing (androidx.media3.datasource.DataSource p0, androidx.media3.datasource.DataSpec p1, boolean p2);

	public void onTransferStart (androidx.media3.datasource.DataSource p0, androidx.media3.datasource.DataSpec p1, boolean p2)
	{
		n_onTransferStart (p0, p1, p2);
	}

	private native void n_onTransferStart (androidx.media3.datasource.DataSource p0, androidx.media3.datasource.DataSpec p1, boolean p2);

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
