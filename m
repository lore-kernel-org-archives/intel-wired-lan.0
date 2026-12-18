Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A90606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 15:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=EqoqK+/R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlRfKJ+9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 74E3740CE7;
	Fri, 18 Dec 2026 15:49:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E5TK4ZiwmSQc; Fri, 18 Dec 2026 15:49:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 91D8840D61
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797608979;
	b=NYSuDTulqYTVWC3OeD4/bEYPgaNHk39EHm7w15g4fUnP6PZIunsOEc5IZNi4UzB8SNh0
	 1od5Awnr5ScUGBPJEsDitHABKH0HIvkVQSh3JhMXRT8O4xnhxfWv28PCxTj7CL0Qyu+tU
	 ATwpUjBR+cIP7YEC2CZSZBPqevW/f+9NGOIchrszotji9hJFN5CrpTXFJ8akBbUnjAl1s
	 L2L50j/fHYN+zR/VUu8GyTRh7GatuaXvD1mofXWK3WOFyuo0BL8TTIDqfhL/WNjun88SC
	 yUGFuueKtYjkjE1kgP5hBeQpYId4XGjR8WrWRSE7u3yc8gClsrKVGOh5Xb2jIsLyleA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608979;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=r2kflQiTJ/26+LjJGRVUFWc2Q6FM9A+OYeSnjCe07aI=;
	b=RFf7B9qSGh3NbauGR3Cw7ad+5yoXGuMAkBD1Bo1tYQrSwMckNsmSlfRJyW/UCoRZ1yVU
	 Gxu0NS+Ka0bTpDMX86NLbWyjVNY5dK+Kh/OrjZXALKdNJ3CPhcKhvH+vo9M+ugEHO5wQl
	 x1pXL+NMpFK4kufynRyknYTtzBm+My7+CxLvVMDVTLBHe0l76hCV7PjdJMRCIDBUW207i
	 zuQ0kUKVgj3JjRexkNdQyYEWFOvm558qYxwcHK2qRGUELZgEEs52KX+9/fhacozcBlOrO
	 2W63hTv2XF6YlpSS48NUynCAztWS/pedqOwk8QsVeZvvT5exCPl83k4k4O+1Mkc5xLA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797608979;
	bh=r2kflQiTJ/26+LjJGRVUFWc2Q6FM9A+OYeSnjCe07aI=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=EqoqK+/ReDQHdkaCENPZO5nYtGfcwecAo4jy3qoVv5IjFkNkVClwwWyX/dh/89TIB
	 EhkH3QUaUCXs2HIjX5KPNiHnkmAs0hGCobnxC2yYqvXDs8I4YuFdwFew678e8ck0xK
	 JFmxLBlXTFQ0gOZ0qdXzGjHnXfD3BCQ29g9qmqjoi6ZUE0Q8b3MogWRjH6x2jBu1mX
	 109r+PZFenvQt5oLsGdGpooresuYkzWzlqZD+PFoyoS5Qh1/yyC3hsEdqX2Fkbhh7i
	 WAsX2PnQPhFM85Oe5BJjpotobL53QypJmcrEIfBA7zkjvooZdQPo9TgAfTQyY9um6T
	 OfKiAx2gMrlIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 91D8840D61;
	Fri, 18 Dec 2026 15:49:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A1067364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:49:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9332A82335
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:49:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qh8jnwr8LajN for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 15:49:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A347F8230E
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=PlRfKJ+9
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A347F8230E
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:49:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9358B40618;
 Fri, 18 Dec 2026 15:49:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A0841F000DB;
 Fri, 18 Dec 2026 15:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797608975;
 bh=r2kflQiTJ/26+LjJGRVUFWc2Q6FM9A+OYeSnjCe07aI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PlRfKJ+9VWxycF7GlISBNEVV8sFHZ27SdPwVdo+8OQ4Ec77xciEjCyyx9XWyPyel0
 fKtNbWozufgGycoJlGaGnTmXTFdH9r24bqAT+za/yzkcg2xamaSGJ8GH7BkRhMZNRL
 gpk5d9aXYx1VS01B3bxQr9ulRzs34NLoFuCIvIF2ChgBJHN63YT5VVY8WTCtzs5Mth
 te6A5/+ne1nrMqQK84j9I0I5QSxB3s/oYXGQyEbNc6Xvwee2QnY+ixY1NxE7mRkWPY
 L3KC1/bfIj4NJ3JWSMea5DW2wR6iNjLPHK0BjYautubUo3v+/fmyI01jMUIR9Yp6wU
 9D2DKmM8XTGfw==
Message-ID: <sashiko-outbox-278092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v10 1/5] igb: resume the device before changing XDP
 or XSK settings
To: "Antonio Quartulli" <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217154909.2455384-2-antonio@mandelbit.com>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
 <20261217154909.2455384-2-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:49:34 +0000
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] igb: ABBA lock inversion between rpm_lock and RTNL via
  pci_disable_sriov()
- [High] igb: ABBA deadlock between pm_runtime_get_sync() in igb_xdp()
  and suspend
--

commit 0444d8eee32154c0166937a27ee935bbb582fccd
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: resume the device before changing XDP or XSK settings

This commit resumes the device during igb_xdp(), adds adapter->rpm_lock to
serialize XDP/XSK setup with runtime resume ring rebuilds, and guards XDP
and XSK setup paths against rings left unconfigured or without resources
after a failed resume.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 131df3e09ba14..5aefc605a464a 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -2941,16 +2975,32 @@ static int igb_xdp_setup(struct net_device *dev, =
struct netdev_bpf *bpf)
>  static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
>  {
>  	struct igb_adapter *adapter =3D netdev_priv(dev);
> +	int err;
> +
> +	/* The rings only exist while the device is resumed, and a runtime
> +	 * resume rebuilds them holding rpm_lock. If resuming fails, the device
> +	 * stays detached, with rings that have no resources: igb_xdp_setup()
> +	 * and igb_xsk_pool_setup() check for that.
> +	 */
> +	pm_runtime_get_sync(&adapter->pdev->dev);
> +	mutex_lock(&adapter->rpm_lock);

[Severity: High]
Can calling pm_runtime_get_sync() here deadlock with igb_runtime_suspend()
over rtnl_mutex?

igb_xdp() holds rtnl_mutex.  If an idle runtime suspend starts concurrently
on a link-down interface, igb_runtime_suspend() enters __igb_shutdown()
with RPM_SUSPENDING set and blocks on rtnl_lock(), while rpm_resume()
sleeps in TASK_UNINTERRUPTIBLE waiting for the suspend to finish:

CPU0                              CPU1
----                              ----
rtnl_lock()
                                  runtime_status =3D RPM_SUSPENDING
igb_xdp()
  pm_runtime_get_sync()
    rpm_resume()                  igb_runtime_suspend()
      /* waits for suspend */       __igb_shutdown()
                                      rtnl_lock()

 *** DEADLOCK ***

CPU0: ndo_bpf() -> igb_xdp() -> pm_runtime_get_sync() -> rpm_resume()
CPU1: igb_runtime_suspend() -> __igb_shutdown() -> rtnl_lock()

While __igb_shutdown() taking RTNL predates this patch for paths like
ethtool, XDP_SETUP_XSK_POOL (including deferred AF_XDP socket release via
xp_release_deferred()) and non-resetting XDP_SETUP_PROG calls never called
pm_runtime_get_sync() before.

This exposes those paths to a permanent ABBA deadlock on global rtnl_mutex,
wedging all network control-plane operations.

[ ... ]

> @@ -9618,9 +9662,17 @@ static int __igb_resume(struct device *dev, bool r=
pm)
>  	pci_enable_wake(pdev, PCI_D3hot, 0);
>  	pci_enable_wake(pdev, PCI_D3cold, 0);
> =20
> +	/* Don't let igb_xdp() see the rings being rebuilt. A runtime resume
> +	 * can't take RTNL, as RTNL holders resume the device synchronously:
> +	 * it takes rpm_lock instead.
> +	 */
> +	if (rpm)
> +		mutex_lock(&adapter->rpm_lock);
> +
>  	if (igb_init_interrupt_scheme(adapter, true)) {
>  		dev_err(&pdev->dev, "Unable to allocate memory for queues\n");
> -		return -ENOMEM;
> +		err =3D -ENOMEM;
> +		goto unlock;
>  	}

[Severity: High]
Can holding adapter->rpm_lock across igb_init_interrupt_scheme() invert the
RTNL -> rpm_lock ordering when SR-IOV is enabled?

igb_xdp() takes adapter->rpm_lock under rtnl_mutex.  During a runtime
resume, if pci_enable_msix_range() fails in igb_set_interrupt_capability()
(deterministically on a resume retry after a prior __igb_open() failure
leaves pdev->msix_enabled set), the MSI fallback calls pci_disable_sriov().

With adapter->rpm_lock held, pci_disable_sriov() synchronously removes the
VFs, unbinding igbvf and calling unregister_netdev() -> rtnl_lock():

CPU0                              CPU1
----                              ----
lock(&rtnl_mutex)
                                  lock(&adapter->rpm_lock)
lock(&adapter->rpm_lock)
                                  lock(&rtnl_mutex)

 *** DEADLOCK ***

CPU0: igb_xdp() -> mutex_lock(&adapter->rpm_lock)
CPU1: __igb_resume() -> igb_init_interrupt_scheme() ->
      igb_set_interrupt_capability() -> pci_disable_sriov() -> ... ->
      igbvf_remove() -> unregister_netdev() -> rtnl_lock()

This triggers a lockdep circular locking warning and causes an ABBA
deadlock on global rtnl_mutex if a failed pm_runtime_get_sync() in
igb_xdp() blocks on adapter->rpm_lock while a concurrent runtime resume
retry hits the MSI-X fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217154909.2455=
384-1-antonio@mandelbit.com?part=3D1
