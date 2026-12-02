package crc64b53a6f6c1e1300c1;


public class MainActivity_ListTopInsetReinset
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.view.View.OnAttachStateChangeListener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onViewAttachedToWindow:(Landroid/view/View;)V:GetOnViewAttachedToWindow_Landroid_view_View_Handler:Android.Views.View+IOnAttachStateChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=null\n" +
			"n_onViewDetachedFromWindow:(Landroid/view/View;)V:GetOnViewDetachedFromWindow_Landroid_view_View_Handler:Android.Views.View+IOnAttachStateChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=null\n" +
			"";
		mono.android.Runtime.register ("TaoLive.Phone.MainActivity+ListTopInsetReinset, TaoLive.Phone", MainActivity_ListTopInsetReinset.class, __md_methods);
	}

	public MainActivity_ListTopInsetReinset ()
	{
		super ();
		if (getClass () == MainActivity_ListTopInsetReinset.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+ListTopInsetReinset, TaoLive.Phone", "", this, new java.lang.Object[] {  });
		}
	}

	public MainActivity_ListTopInsetReinset (crc64b53a6f6c1e1300c1.MainActivity p0)
	{
		super ();
		if (getClass () == MainActivity_ListTopInsetReinset.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+ListTopInsetReinset, TaoLive.Phone", "TaoLive.Phone.MainActivity, TaoLive.Phone", this, new java.lang.Object[] { p0 });
		}
	}

	public void onViewAttachedToWindow (android.view.View p0)
	{
		n_onViewAttachedToWindow (p0);
	}

	private native void n_onViewAttachedToWindow (android.view.View p0);

	public void onViewDetachedFromWindow (android.view.View p0)
	{
		n_onViewDetachedFromWindow (p0);
	}

	private native void n_onViewDetachedFromWindow (android.view.View p0);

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
