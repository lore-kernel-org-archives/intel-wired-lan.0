Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1A1606A32D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 03:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sK3r+4n4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOwUxHNR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 76C8B80C87;
	Thu, 10 Dec 2026 03:05:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fPw2LqinS2Xa; Thu, 10 Dec 2026 03:05:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 98837810E1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796871946;
	b=hYLcFWeSvHfRzdcrdBx4vU5Nj7rWyH6dwAos+8Pil8E7V/qp6tNKCq1n9UIcEGU3rfx9
	 iitB1+nerl6nqusvyaUbIxpfKvXqSKUTMGEQOkacO7cdfq7dPc5bmPIk4D6KITcTc3kr+
	 H/uoaUvk500rnrhtqxWv6lyI9wa1sw1ycGYIiI7N7OTrgdlvs0za4ggzVyXXp86vBL44O
	 NS85RC3OCTgNyo/AAyuFYkQrDV4fHX/fSM2YClunbYSfz2jgahL4KRk8GCM2wFHjo+QT6
	 MVdPdmBpdlX0WrkMCMaBzHclPW6TO3mnJDHDj1jrKO2xIV3m+e/YcsItDpzurpht2BQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796871946;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=cVJvW1H66TQ++ZjsAzE5m0+cG7M5TuGdbFAaLWbYTbQ=;
	b=Os/QetNNC03TUu7gzyajYamqL5dsCMH7E5cHdr+aibEiIWj8g+z+2+g9RODAsOsbWHBr
	 z/1GwBwDAOCjQklBeqn0WGG/GvU3lQkV4sfN9tGEDNDevpe07afs/fTdv4wLd5ExST3iR
	 +udqHwAGfOSnWnejy/RfR5+DkGzl/mDvKzD6XAp2VAZQeejH6hr+YcsMePvaJcnGx+SyX
	 PCqTTP6VWJzDN8RCQP27eBNM/tJLdzg/uZjHfj+utuidF7/cg1dq7ak/Qg6vj54mgbj/2
	 CRS6ir4Twyys8JSa02jQl5mgUPzmG5qiGuETfxYnpmveBBwH1901hc7vS4CGtoZbSnw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796871946;
	bh=cVJvW1H66TQ++ZjsAzE5m0+cG7M5TuGdbFAaLWbYTbQ=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=sK3r+4n4eW7fzRD/deHKSJEkNMEU+5Jqmw222vtkoS/HC2EafgBiOc1NcNU5TYz0v
	 etKdTj37ss5zkgsFxlM3WZvBRvi1xswuay+doED8bkJlpMfJFc94rmGRDanl9v9pE3
	 uhdb8QrMo9F9JZH5a0dGU+aIcoL/PCqLLoCMZ0J3yfQHO1y/DZbQXhSWPp9KchrtfK
	 hbJn+4yuoc0onWqY/opNsrkPsc1jQzXeOewXzskarj9aXrvT9YutoP4rK5ftBNTQjm
	 Lz3gQwmutA9ZcafggCpPFNdjKNUvndf3FinbT2Ca94zdK5YWT9vhffxkPMRmK9GCBx
	 vxFG17wvdoKAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 98837810E1;
	Thu, 10 Dec 2026 03:05:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3FF63426
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:05:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 21DAF40B77
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:05:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zc2NKM6akCvo for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 03:05:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0BC1840B34
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iOwUxHNR
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0BC1840B34
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:05:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 43EEF61400;
 Thu, 10 Dec 2026 03:05:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D403A1F0092B;
 Thu, 10 Dec 2026 03:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796871940;
 bh=cVJvW1H66TQ++ZjsAzE5m0+cG7M5TuGdbFAaLWbYTbQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iOwUxHNRUaaeZdEuzQBECT46Lhd+roHpnqIUr9wZe8tJtVXa9pfNd+fzI1+UbnGYo
 UeHotwtx3CmpQcwmg5zaira5aXkVih2kXhr2MM0mQMhvkvGGzhYIZwFvCTVn+j46/Q
 2OVQheDndFx6uEYyeyesyanm17Lt2V8vdFvdnN/wus9BznfMRpevNz0zoHOV3HIa8H
 3wHgx7SRRSiHlhcr8jzq5jXJn/Sy14dP+V7cxdXHvVxmwUEcfWmLPKvFgMecQpvboq
 Uq/Pn1AAWArounKyz3vB3C+lm7dUYnTOAL3q8wqNoZrXSH4L3CJbjacPNoR9wug8sC
 eZDte6oRjxoHA==
Message-ID: <sashiko-outbox-260020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 1/3] idpf: reset the device before removing the
 RDMA aux devices
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209030522.1257086-2-jmoroni@google.com>
References: <20261209030522.1257086-1-jmoroni@google.com>
 <20261209030522.1257086-2-jmoroni@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 03:05:39 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] idpf: idpf_idc_issue_reset_event() device_lock prevents
  remove reset wait
--

commit f7b7871d713d506edf33306ae8f897d1ca50f4cf
Author: Jacob Moroni <jmoroni@google.com>

idpf: reset the device before removing the RDMA aux devices

This commit delays core and default mailbox deinitialization in
idpf_init_hard_reset() until after the hardware reset completes, and adds
a new IIDC_RDMA_EVENT_AFTER_RESET event delivered before removing the
RDMA auxiliary devices.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/eth=
ernet/intel/idpf/idpf_lib.c
> index f0ebc0f186204..795e1f15cfa57 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1939,15 +1939,16 @@ static void idpf_init_hard_reset(struct idpf_adap=
ter *adapter)
>  	/* Prepare for reset */
>  	if (test_bit(IDPF_HR_DRV_LOAD, adapter->flags)) {
>  		reg_ops->trigger_reset(adapter, IDPF_HR_DRV_LOAD);
> -	} else if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
> -		bool is_reset =3D idpf_is_reset_detected(adapter);
> -
> -		idpf_idc_issue_reset_event(adapter->cdev_info);
> +	} else if (test_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
> +		/* Notify the RDMA driver that a reset is pending. It will be
> +		 * notified again after the reset completes before the aux devs
> +		 * are removed.
> +		 */
> +		idpf_idc_issue_reset_event(adapter->cdev_info,
> +					   IIDC_RDMA_EVENT_WARN_RESET);
> =20
> -		idpf_vc_core_deinit(adapter);
> -		if (!is_reset)
> +		if (!idpf_is_reset_detected(adapter))
>  			reg_ops->trigger_reset(adapter, IDPF_HR_FUNC_RESET);
> -		idpf_deinit_dflt_mbx(adapter);
>  	} else {
>  		dev_err(dev, "Unhandled hard reset cause\n");
>  		err =3D -EBADRQC;
> @@ -1962,6 +1963,13 @@ static void idpf_init_hard_reset(struct idpf_adapt=
er *adapter)
>  		goto unlock_mutex;
>  	}
> =20
> +	if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
> +		idpf_idc_issue_reset_event(adapter->cdev_info,
> +					   IIDC_RDMA_EVENT_AFTER_RESET);
> +		idpf_vc_core_deinit(adapter);
> +		idpf_deinit_dflt_mbx(adapter);
> +	}
> +
>  	/* Reset is complete and so start building the driver resources again */
>  	err =3D idpf_init_dflt_mbx(adapter);
>  	if (err) {

[Severity: Medium]
Can delivering IIDC_RDMA_EVENT_AFTER_RESET under device_lock() in
idpf_idc_issue_reset_event() prevent ig3rdma_core_remove() from waiting for
the hardware reset to complete, leading to DMA-after-free on a concurrent
driver unbind?

idpf_init_hard_reset() sends IIDC_RDMA_EVENT_WARN_RESET and sleeps in
idpf_check_reset_complete() while the RDMA core auxiliary device stays bound
and unlocked.  If sysfs unbind runs during that window, it holds
device_lock(&cdev_info->adev->dev) and blocks IIDC_RDMA_EVENT_AFTER_RESET:

CPU0 (idpf_init_hard_reset)         CPU1 (sysfs unbind)
---------------------------         -------------------
idpf_idc_issue_reset_event(WARN_RESET)
  /* rf->reset =3D true */
reg_ops->trigger_reset(...)
idpf_check_reset_complete()
  /* sleeps for seconds */
                                    device_release_driver_internal()
                                      device_lock(&cdev_info->adev->dev)
                                      ig3rdma_core_remove()
                                        complete_all(&rf->reset_comp)
                                        irdma_ctrl_deinit_hw(rf)
                                          dma_free_coherent()
                                            <-- DMA-after-free
idpf_idc_issue_reset_event(AFTER_RESET)
  device_lock(&cdev_info->adev->dev)  /* blocks on CPU1 */

Because ig3rdma_core_remove() cannot wait for an event that requires
device_lock(), commit "RDMA/irdma: Wait for reset completion before releasi=
ng
memory" wakes rf->reset_comp early with rf->hw_reset_done still false.

Teardown then skips hardware destroy commands (since rf->reset is true) and
frees DMA memory for control queues and IB resources, while also waking any
irdma_wait_hw_reset() callers before the hardware reset finishes.

Signaling reset completion without taking device_lock(&cdev_info->adev->dev)
would let ig3rdma_core_remove() wait for the hardware reset before freeing
DMA memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209030522.1257=
086-1-jmoroni@google.com?part=3D1
