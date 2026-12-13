Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02980606A31D
	for <intel-wired-lan@archiver.kernel.org>; Sun, 13 Dec 2026 02:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Ej+NdiMa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OelDCRsa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D3977605E0;
	Sun, 13 Dec 2026 02:28:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 96RpgdICFxF2; Sun, 13 Dec 2026 02:28:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0427860613
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797128915;
	b=fpsnGcSE9uJYetcd7dYxMxGluIrYoAzp/5qbPpCCxv2X+BkFd+UGFjZBYDDQekirCxOc
	 8L+7v3mvC7V0H9QXfzlLOI6TL423CN0Y1VhRDGv7STOQGkP6Fat8Hw7GUcXRF1Y01ZoGw
	 W6ekKiUsRZRdPMlZTCTY67+HevAlYe7XdWxqHDOCYqCgGnCN0GkNb9aizRtjbcJhQYpGY
	 ZCZDGfExCX2pndjso8J0vM6nLXFgL3bFWiqfdYbR7Y6qTGGbxyeud+jVtK0+kpkhinCn6
	 s7gg4y8WUOdlDqIBJY5KIYykHXR6OIvt4qV2yNyj7LRuy9NGHPgOPhRKJWKT6IvZsIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797128915;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=JzU+hIs0HFY7eE+Zgpug4lwav1bNsXTOkZSUnSmACvY=;
	b=BES6kxc+86aDXyfm1GNX4XeE6klK3nRqxa58eP6BPQQbmQwLdC2LJqoLDlJu5XRknfqX
	 ffAP63hGMOr/EhqdVziVdspgxAMIvYbVYVXWPdFCBs4LqEdoP2hL0Telxd0Z6eWs3zKhE
	 z9VN5qk9AFBfxu581HDzZAzU0rom9Cbi4nLPHNb3YdPzUjr+yy54+b0Sur78eo0aR3IsE
	 qjsouDXFwHBJ2/k4Kyq5YdeDffkZQqdf5wIH/5u7b/Pzrj2a54jrB6jZfhh0OFecqyVnN
	 A6/VSesAqzUEGBYwpGwBrppAOnDZSAWypgk+xZA+pQkT9Q+ePEYcb2UYTRV2EUe0dIw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797128915;
	bh=JzU+hIs0HFY7eE+Zgpug4lwav1bNsXTOkZSUnSmACvY=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Ej+NdiMaS+VajCxR/ImRgc3vUvocP2gh3CsNL9TnJL2ZidNBJLEaRUhCD0Ir6GxE/
	 YdZF9DpI+wVD6kIek7uksLso+nhD2ph99d275gKmi3MWWy0BEkhiAn6l17iB51w/gL
	 B+Sbxs0LADQRC/VWum5BkveQjTmXNMYzEpDXZKlwlr2yYMfN/0JP0jgxSK9IDIAy3S
	 R6Y+12s/X4kzjLqqILzKQDvjCFg/V3q9ywKoksLla+0ZbNbXz1NBlW7e7ZDjK8M8H3
	 hNbEmRSZgHeM8vFMAZp5XyKxV7m2cNgfMRM8acK4CZliK8lgjYUwsYIagmPBaIyOEC
	 A2Gy7J3rb4i7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0427860613;
	Sun, 13 Dec 2026 02:28:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B115D2DF
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 02:28:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A2EEA4065D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 02:28:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wFPjysnkaS0b for <intel-wired-lan@lists.osuosl.org>;
 Sun, 13 Dec 2026 02:28:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9FD354064F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=OelDCRsa
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9FD354064F
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 02:28:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AC41460261;
 Sun, 13 Dec 2026 02:28:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F6C1F01563;
 Sun, 13 Dec 2026 02:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797128909;
 bh=JzU+hIs0HFY7eE+Zgpug4lwav1bNsXTOkZSUnSmACvY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OelDCRsa78ZXFe0SA4Yj3bP/EYSXAT1r7goMrB2cJtXFK9pHvyIDgFSNvIPZOw7Bm
 53z9KevSmaku16YAmn9ga+lzBKCRxvj04KzcKvxZ9x1ChIAvCEiALglvU7g3LUedNW
 DY8S+e3iBj4jwl/Ui37Lk0jrX8DueF7r0Ypk/R+FCqi5ipizM4WokjVm89PHt9bHrR
 O3L2R8botEQ9aqZwxSxAM225onW1JulvVaucspFq/o8NWpogX14vH1m7pXnCYjoasF
 M4DygWCCEvumW+ua80dR3jmikoVygRAZFv4PftNEtBP3aQOtZ1vUUvmixN/KqJ3WiF
 /wMHc6Jme0VfA==
Message-ID: <sashiko-outbox-266219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2 2/3] RDMA/irdma: Wait for reset completion
 before releasing memory
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261212022755.747945-3-jmoroni@google.com>
References: <20261212022755.747945-1-jmoroni@google.com>
 <20261212022755.747945-3-jmoroni@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 02:28:28 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/irdma: device_lock inversion with AFTER_RESET in
  ig3rdma_core_remove()
--

commit 3f4abd2dcd2706903520cc24e4e9db63663ee0bb
Author: Jacob Moroni <jmoroni@google.com>

RDMA/irdma: Wait for reset completion before releasing memory

When a destroy CQP command fails due to a pending reset on idpf, this
commit waits up to 30 seconds for IIDC_RDMA_EVENT_AFTER_RESET before
returning success, and completes the wait early on WARN_REMOVE or during
core removal when no reset has started.

> diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infiniban=
d/hw/irdma/ig3rdma_if.c
> index b3e49e5bef104..e7a88e0c135bb 100644
> --- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
> +++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c

[ ... ]

> @@ -211,6 +225,12 @@ static void ig3rdma_core_remove(struct auxiliary_dev=
ice *aux_dev)
>  	struct iidc_rdma_core_dev_info *cdev_info =3D idc_adev->cdev_info;
>  	struct irdma_pci_f *rf =3D auxiliary_get_drvdata(aux_dev);
> =20
> +	/* Reset events cannot be delivered during core removal. If idpf has
> +	 * not started a reset, it cannot start one until removal is done, so
> +	 * stop waiting. Otherwise, let the destroys wait for the timeout.
> +	 */
> +	if (!rf->hw_reset_started)
> +		complete_all(&rf->reset_comp);
>  	idpf_idc_vport_dev_ctrl(cdev_info, false);
>  	irdma_ctrl_deinit_hw(rf);
>  	ig3rdma_decfg_rf(rf);

[Severity: Medium]
Can leaving rf->reset_comp incomplete here invert
device_lock(&aux_dev->dev) against IIDC_RDMA_EVENT_AFTER_RESET?

During an idpf hard reset, idpf_init_hard_reset() delivers WARN_RESET and
polls for reset completion while holding adapter->vport_ctrl_lock.  If
rmmod irdma or sysfs unbind enters ig3rdma_core_remove() in that window,
it holds device_lock(&aux_dev->dev) while waiting for AFTER_RESET:

CPU0 (rmmod / unbind)             CPU1 (idpf_init_hard_reset)
---------------------             ---------------------------
                                  mutex_lock(&adapter->vport_ctrl_lock)
                                  idpf_idc_issue_reset_event(WARN_RESET)
                                    rf->reset =3D true
                                    rf->hw_reset_started =3D true
device_lock(&aux_dev->dev)
ig3rdma_core_remove()
  idpf_idc_vport_dev_ctrl(false)
    ...
    irdma_dereg_mr()
      irdma_wait_hw_reset()
        wait_for_completion_timeout(&rf->reset_comp, ...)
                                  idpf_idc_issue_reset_event(AFTER_RESET)
                                    device_lock(&aux_dev->dev)
                                      <-- blocked until 30s timeout

Both driver removal and idpf LAN recovery stall for 30 seconds with
adapter->vport_ctrl_lock held and LAN netdevs detached.

When irdma_wait_hw_reset() times out, rf->hw_reset_done is still false
even though the reset already completed.  irdma_dereg_mr() then returns
-EBUSY, triggering WARN_ON(!list_empty(&ufile->uobjects)) in
uverbs_destroy_ufile_hw() and leaking the pinned user MR pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212022755.7479=
45-1-jmoroni@google.com?part=3D2
