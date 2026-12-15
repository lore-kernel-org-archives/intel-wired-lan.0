Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F65A606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 00:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=X6e79eja;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRJ3U0/+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DDB9F608E0;
	Tue, 15 Dec 2026 00:38:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JAbvj5ghnVrg; Tue, 15 Dec 2026 00:38:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 74B4A60600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295083;
	b=XmEH0/rSCYHV582RjPefebNXoxIdpOmOuJePWKPQcaO9LvkeLS1aH2zhnUzkOw4f2Sne
	 SJh9oeY5Co8bOGrv8rKPg/0l0vdJMvhITsdTUQYpE0Cnd8zbWrtTESDVs3nQFUoaNtnTk
	 WUDtP2HFbXK84LJoGG+Oy7QjzPel7j6kZB/UFQ6pYmMskJvwQ6ahLZeTd+GddAuLPB6AI
	 QjtVMFSp5wO2YnIVd3x3Ey1x1273tL8quPcuThidkEdZz+v2uXLz1MkNo8U8nLoUDm3AF
	 S1j1OxtiRvCiDKI0n/s4f9P69kJGdUYXW5Kon5wkIVPBgNmrOWjj9wf1SktgMfOcD1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295083;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=pjbgQei1ED3Xmly6SIvRFPyHKt8ooje6BIeS/oAanak=;
	b=rfK3lbLdHWZg7xsDFyi5vWXzDP5GrxBYOvW4NeLhNlZJf7k0Qacstv9tZrN7gnkv+F3D
	 ieauWwIMlO9mbz2fvgRrYQZu1WfVUa//bFQpcVQY0nMFf22XVfaZdIhe3cwT39X0RGzZS
	 clDvS4myIkyiddL8OhHevrg7IdhOnc26Hu8ZPuJbfTAdsGX4r0z9s1OHz5wRDOBKsT5zC
	 bwftAnpabbFS8okDYDkJROrgzJ03S4IQsUWCitjaCczqTsKRqH72a5gZp/Cgzz6u9fm4W
	 a3b0rSfmICymnJ/Z0GrcULdkG2NWfL9I1qJVwgOTOrXjfwVPXBvVl6rHlTJI7pDbK0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797295083;
	bh=pjbgQei1ED3Xmly6SIvRFPyHKt8ooje6BIeS/oAanak=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=X6e79ejalvHC0XPybqSNSPK3XOcsOABc8jJ5G4MqBtJqKzlGzyOD4pZXUvu/SyY/e
	 EmqKMP3XlsU2Qc0Ty1/k1BwCm9ZaSr/3gguu+DoxU099lQVzEDQLQShW6XydtcLtrH
	 VK2NO++ElUZr06Er7lSMT94CyZBzXDHQRPNDWwJHlnZHzMp0RUE5zhglwEwOHood15
	 jkxAzfzAeh2CXfOaVYvmmoTnzFW3v3T0XEi9fZZ8xXOL39PmQClLZMZCidVnS0Ov52
	 JLPHN9I4UM1irSi4q6uZhFovdNjoxVLkJnZg3pHJ6+m/V7OeKa7WatekTANN0P6Fbu
	 pLEl1g1+Ah52A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 74B4A60600;
	Tue, 15 Dec 2026 00:38:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 14D42D7
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:38:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ECE44400E9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:38:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FH6IDO-9W7lw for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 00:38:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D4F5840068
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=WRJ3U0/+
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D4F5840068
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:38:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 746E261D9F;
 Tue, 15 Dec 2026 00:37:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17B9A1F00936;
 Tue, 15 Dec 2026 00:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797295079;
 bh=pjbgQei1ED3Xmly6SIvRFPyHKt8ooje6BIeS/oAanak=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WRJ3U0/+D8k+uqKGScTW9mIXLJldL0C1+Z9Zg9qakiKqPPRYzKD2+YoovneU9DAvm
 YfyorN7JW2hLHVjjPFP0uNWPJyaafmgBu8RQisibYVx0GH5q8UvdG7456aIleZ1sgJ
 f5NLv5w3F75h5OwJIuvNQhE77Zxdf8yHHNZM64vbe/g2ZohIMDEN3K2V3+BOwwGQtH
 za1mHNzB3AaRhUCLa6/hsb754LP/YLMFYEHo0a3CGHUMDIy0Oiw28XoCSCGXRr/PIb
 AryGwMqGmAXWUEHlK6+zjEFEeh3zqGfGLEM2BuPmT31MlPJC/Y6h7YFwdQ2rr7vZEu
 kq7WTTVVYQnHA==
Message-ID: <sashiko-outbox-269716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v5 2/5] ice: add PF to PTP port list only after
 initializing
To: "Jacob Keller" <jacob.e.keller@intel.com>,
 "Intel Wired LAN" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261214-jk-e825-e830-timecounter-v5-2-04afed17f504@intel.com>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-2-04afed17f504@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 00:37:58 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: ice_ptp_init() frees kworker before
  ptp_clock_unregister()
--

commit 3165b2f94e31b43920f67f00beff739474edee0b
Author: Jacob Keller <jacob.e.keller@intel.com>

ice: add PF to PTP port list only after initializing

This commit reorders ice_ptp_init() so that the PTP kworker and port
timestamp tracker are initialized before ice_ptp_setup_pf() adds the PF
to the shared PTP port list, and delays queuing the periodic work until
the state is ICE_PTP_READY.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ether=
net/intel/ice/ice_ptp.c
> index 4ac30bb92a075..58872e25c2340 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
[ ... ]
> @@ -3551,16 +3556,19 @@ void ice_ptp_init(struct ice_pf *pf)
> =20
>  	ptp->state =3D ICE_PTP_READY;
> =20
> -	err =3D ice_ptp_init_work(pf, ptp);
> -	if (err)
> -		goto err_exit;
> +	/* Start periodic work now that the state is READY */
> +	kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
> =20
>  	dev_info(ice_pf_to_dev(pf), "PTP init successful\n");
>  	return;
> =20
> -err_clean_pf:
> +err_release_tx_tracker:
> +	ice_ptp_release_tx_tracker(pf, &ptp->port.tx);
> +err_release_kworker:
> +	kthread_cancel_delayed_work_sync(&ptp->work);
> +	kthread_destroy_worker(ptp->kworker);
> +	ptp->kworker =3D NULL;
>  	mutex_destroy(&ptp->port.ps_lock);
> -	ice_ptp_cleanup_pf(pf);
>  err_exit:
>  	/* If we registered a PTP clock, release it */
>  	if (pf->ptp.clock) {

[Severity: Medium]
Can err_release_kworker destroy ptp->kworker while a concurrent /dev/ptpN
callback is still using it?

On the clock-owner PF, ice_ptp_init_owner() publishes /dev/ptpN before
ice_ptp_init_work() and ice_ptp_init_port() run.  If ice_ptp_init_port()
fails, err_release_kworker cancels ptp->work, destroys ptp->kworker, and
clears it to NULL before err_exit calls ptp_clock_unregister() to drain
active callbacks:

CPU0                              CPU1
ice_ptp_init()
  ice_ptp_init_owner()
    ptp_clock_register()
  ice_ptp_init_work()
  ice_ptp_init_port() -> -ENOMEM
  kthread_cancel_delayed_work_sync(...)
  kthread_destroy_worker(ptp->kworker)
                                  ice_ptp_adjtime()
                                    ice_ptp_reset_cached_phctime()
                                      kthread_queue_delayed_work(
                                        pf->ptp.kworker, ...)
                                        <-- use-after-free
  ptp->kworker =3D NULL
  ptp_clock_unregister(ptp->clock)

ice_ptp_adjtime() and ice_ptp_settime64() do not check pf->ptp.state, and
when ICE_CFG_BUSY is held concurrently, ice_ptp_reset_cached_phctime()
queues pf->ptp.work onto pf->ptp.kworker.  Depending on timing, this
triggers a use-after-free, a NULL pointer dereference, or leaves an armed
delayed-work timer referencing the freed kworker.

Unregistering pf->ptp.clock before destroying ptp->kworker (or deferring
ice_ptp_create_clock() until after the fallible setup steps succeed) would
close this window.

Later in this series, commit "ice: store cached PHC time in ice_adapter"
removes the kthread_queue_delayed_work() call from
ice_ptp_reset_cached_phctime(), though standalone stable backports of this
patch and bisection before that commit remain exposed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-jk-e825-e8=
30-timecounter-v5-0-04afed17f504@intel.com?part=3D2
