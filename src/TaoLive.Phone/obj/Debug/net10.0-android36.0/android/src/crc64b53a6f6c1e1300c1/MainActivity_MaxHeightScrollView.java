package crc64b53a6f6c1e1300c1;


public class MainActivity_MaxHeightScrollView
	extends android.widget.ScrollView
	implements
		mono.android.IGCUserPeer
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onMeasure:(II)V:GetOnMeasure_IIHandler\n" +
			"";
		mono.android.Runtime.register ("TaoLive.Phone.MainActivity+MaxHeightScrollView, TaoLive.Phone", MainActivity_MaxHeightScrollView.class, __md_methods);
	}

	public MainActivity_MaxHeightScrollView (android.content.Context p0, android.util.AttributeSet p1, int p2, int p3)
	{
		super (p0, p1, p2, p3);
		if (getClass () == MainActivity_MaxHeightScrollView.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+MaxHeightScrollView, TaoLive.Phone", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android:System.Int32, System.Private.CoreLib:System.Int32, System.Private.CoreLib", this, new java.lang.Object[] { p0, p1, p2, p3 });
		}
	}

	public MainActivity_MaxHeightScrollView (android.content.Context p0, android.util.AttributeSet p1, int p2)
	{
		super (p0, p1, p2);
		if (getClass () == MainActivity_MaxHeightScrollView.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+MaxHeightScrollView, TaoLive.Phone", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android:System.Int32, System.Private.CoreLib", this, new java.lang.Object[] { p0, p1, p2 });
		}
	}

	public MainActivity_MaxHeightScrollView (android.content.Context p0, android.util.AttributeSet p1)
	{
		super (p0, p1);
		if (getClass () == MainActivity_MaxHeightScrollView.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+MaxHeightScrollView, TaoLive.Phone", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android", this, new java.lang.Object[] { p0, p1 });
		}
	}

	public MainActivity_MaxHeightScrollView (android.content.Context p0)
	{
		super (p0);
		if (getClass () == MainActivity_MaxHeightScrollView.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+MaxHeightScrollView, TaoLive.Phone", "Android.Content.Context, Mono.Android", this, new java.lang.Object[] { p0 });
		}
	}

	public void onMeasure (int p0, int p1)
	{
		n_onMeasure (p0, p1);
	}

	private native void n_onMeasure (int p0, int p1);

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
