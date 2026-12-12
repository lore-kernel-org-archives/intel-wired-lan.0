Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E45606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 09:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Wg9OY9ry;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sl+0B7sg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D966781E4B;
	Sat, 12 Dec 2026 09:20:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QIMPX2I4TgiB; Sat, 12 Dec 2026 09:20:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 01691812FA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797067259;
	b=FdrvUIN5z8renpBXLgPJfaqP8RVJZMCv+T31wrHrw8oSs8I3M6gVBW8uXf1HYLggHyOg
	 bPAzcpPgRA0kRY4N1Q3viHywSzQhc1cO3DtGr4mX9RSDtEn1Spw1Txhdy9g+efXiNRVnW
	 HMOEguXrOaCa/s7Ar5Q1wJHb22A0JlXAy+N+yeQdTBLPMabkK3e61+HB0sdz2YpVTz06C
	 2D08/lyTaPgWo8z12Qo8jcJYeDu8+RhLNAKEKItb9IqA9fRtsV+hVrBnIJ4sm5VqwjXbJ
	 mYqCiWOIrUlkLdZhURFmp5udhOpXaVRwcS4J6ka1pwDndRzFYY/+z7X7ZKS6/6zQy6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067259;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=rS8iNbikC4kWtZLGgjoN7H2xACzBESeL5a9rzSU6U7o=;
	b=Edy1V/4ADxq+B5RiuEcVhnXPExxD0pQeSWoDALdvBkP652XJby3B3L6xc0s1k6nkByZf
	 Q0v6yKCicDMOGmasd1dN0VVy50ms2Pppe1A1Cl1c8344PfV2/VIKLcgHmgXDZYpE90kFF
	 7fPmc9zr2VEUvM07UCjSMjTM04OZCG5iyB+e0ohlCgVIf3HicMj+1FprciPkf+8jieUmc
	 hh7j8PqopxvOqilcftr9Lo7TZ6F23ITYDhwKXGmQYAZP98oSX1q5GlaxHonKk1dkxWmPA
	 G8h+RUrU+1ikDrh/n+YQQbFbDXHQgNc9YZ8PWFv9+HpXVBfyC3DafN8f+bUi1vUluSw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797067259;
	bh=rS8iNbikC4kWtZLGgjoN7H2xACzBESeL5a9rzSU6U7o=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Wg9OY9rywNadsFCwuNLq/i5TKDslIwpszuiQa2xhSKqE0xCeaGzN9iU/vwnRyS+hB
	 nU10/c7P134yuX+VWrEI/NoRt4H8B+vtXc+mfe7U5QI1hsMpNiVUpNSAMLdeFT8LWd
	 bFWi5Ga6RXm+dFxwF29W7Cm+CIE/T1it4k8SdnUhMtxVEbaXXkHtrsr1jp+lVL26Rc
	 mfnaM+ZEryW0/cqCJCwjXVGoXp7yGnI0tqgy+433ts1WjNMnTts4W+mE/iOQ5J2085
	 3Xhcz6mF8YFzutMdAESmDK9SomixT8oaKM6FUDMxrh3421KFeoM5wZkOb0/eoXQrG8
	 NUVcnPMJyV7yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 01691812FA;
	Sat, 12 Dec 2026 09:20:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 78F38D3
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 09:20:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5E92240BE6
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 09:20:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id slVKQPPVturV for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 09:20:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4CF7040BE5
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Sl+0B7sg
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4CF7040BE5
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 09:20:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DA917605C7;
 Sat, 12 Dec 2026 09:20:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7DF1F00936;
 Sat, 12 Dec 2026 09:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797067254;
 bh=rS8iNbikC4kWtZLGgjoN7H2xACzBESeL5a9rzSU6U7o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Sl+0B7sgVhbCeHfHRxeYTRvOkNCJExe3l81GtfM/Q4tUafZBRmdaMOZdyjj5SNDsL
 PBkd9PLJFJzCGktFYt5p+s59C3ApQFRbu6EbTkt9TlKXnupdUqL7/ZokB+H+mSksTt
 /ehzVppTCjTrFAlGrL5iGKiz2hED44UWHO/zFFsMCtF1ROOudpgTeQ1NYUn9CSArFn
 0nj27jbGkwZzVk+1WCuKKmXQL4iiunArU7ZV4dswBQnUVo3derTo9hrNzvSIU+oRY9
 9Zu+iFwbnBWTU9/qqST9ntjqbWImvCjeAM5i0kUO8YngRiEOUaK6rUJzGYZ3OI+Xoq
 BaUlIJEVp+uUA==
Message-ID: <sashiko-outbox-265269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] igb: initialize PTP before publishing the clock device
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 09:20:54 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] igb: uncancelled ptp_overflow_work in igb_ptp_init() when PTP
  is disabled
- [Low] igb: igb_ptp_init() logs PCI address and err_register logs eth%d
--

commit 1e83bce1a8272ce8a59414d0486bb9e57de93966
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

igb: initialize PTP before publishing the clock device

This commit moves igb_ptp_init() ahead of register_netdev() in
igb_probe() and initializes the PTP lock, work items, timestamping
config, and hardware timer before calling ptp_clock_register().

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 131df3e09ba14..4302aeb38380f 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -3535,6 +3535,9 @@ static int igb_probe(struct pci_dev *pdev, const st=
ruct pci_device_id *ent)
>  	 */
>  	igb_get_hw_control(adapter);
> =20
> +	/* do hw tstamp init after resetting */
> +	igb_ptp_init(adapter);
> +
>  	strcpy(netdev->name, "eth%d");
>  	err =3D register_netdev(netdev);
>  	if (err)

[Severity: Low]
Does moving igb_ptp_init() before register_netdev() change the PHC log
messages?

Early in igb_probe(), netdev->name is temporarily set to pci_name(pdev),
so igb_ptp_init() will now log "added PHC on <pci-addr>" instead of the
registered interface name.

If register_netdev() fails before assigning an interface number,
err_register calls igb_ptp_stop() while netdev->name still holds the
literal "eth%d" template, logging "removed PHC on eth%d".

[ ... ]

> diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ether=
net/intel/igb/igb_ptp.c
> index 638d8242b66bb..85b0df5b71d67 100644
> --- a/drivers/net/ethernet/intel/igb/igb_ptp.c
> +++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
> @@ -1378,27 +1378,29 @@ void igb_ptp_init(struct igb_adapter *adapter)
>  		return;
>  	}
> =20
> +	spin_lock_init(&adapter->tmreg_lock);
> +	INIT_WORK(&adapter->ptp_tx_work, igb_ptp_tx_work);
> +
> +	if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
> +		INIT_DELAYED_WORK(&adapter->ptp_overflow_work,
> +				  igb_ptp_overflow_check);
> +
> +	adapter->tstamp_config.rx_filter =3D HWTSTAMP_FILTER_NONE;
> +	adapter->tstamp_config.tx_type =3D HWTSTAMP_TX_OFF;
> +
> +	igb_ptp_reset(adapter);
> +
>  	adapter->ptp_clock =3D ptp_clock_register(&adapter->ptp_caps,
>  						&adapter->pdev->dev);
>  	if (IS_ERR(adapter->ptp_clock)) {
>  		adapter->ptp_clock =3D NULL;
>  		dev_err(&adapter->pdev->dev, "ptp_clock_register failed\n");
> +		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
> +			cancel_delayed_work_sync(&adapter->ptp_overflow_work);
>  	} else if (adapter->ptp_clock) {
>  		dev_info(&adapter->pdev->dev, "added PHC on %s\n",
>  			 adapter->netdev->name);
>  		adapter->ptp_flags |=3D IGB_PTP_ENABLED;

[Severity: High]
Can this leave adapter->ptp_overflow_work scheduled when
CONFIG_PTP_1588_CLOCK is disabled?

CONFIG_IGB depends on PTP_1588_CLOCK_OPTIONAL, so igb_ptp_init() still
runs when PTP is disabled and ptp_clock_register() returns NULL.
Because igb_ptp_reset() now schedules ptp_overflow_work beforehand, a
NULL return skips both the IS_ERR() cleanup and setting IGB_PTP_ENABLED.

With IGB_PTP_ENABLED unset, igb_ptp_suspend() returns early on
igb_remove(), leaving the work armed across pci_iounmap() and
free_netdev().  When igb_ptp_overflow_check() fires, it hits a
use-after-free and MMIO page fault.

This reintroduces the crash fixed by commit b888c510f7b3 ("igb: Avoid
starting unnecessary workqueues").  Checking IS_ERR_OR_NULL() before
cancelling ptp_overflow_work, or only scheduling it after registration
succeeds, would avoid the regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092035.5610=
22-1-yuanfuxie@stu.pku.edu.cn?part=3D1
