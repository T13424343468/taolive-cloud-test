package crc64b53a6f6c1e1300c1;


public class MainActivity_EmptyLinkSpan
	extends android.text.style.ClickableSpan
	implements
		mono.android.IGCUserPeer
{

	public MainActivity_EmptyLinkSpan ()
	{
		super ();
		if (getClass () == MainActivity_EmptyLinkSpan.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+EmptyLinkSpan, TaoLive.Phone", "", this, new java.lang.Object[] {  });
		}
	}

	public void onClick (android.view.View p0)
	{
		n_onClick (p0);
	}

	private native void n_onClick (android.view.View p0);

	public void updateDrawState (android.text.TextPaint p0)
	{
		n_updateDrawState (p0);
	}

	private native void n_updateDrawState (android.text.TextPaint p0);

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
