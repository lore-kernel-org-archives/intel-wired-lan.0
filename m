Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4B7606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 03:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hXafKuew;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WC2VwmfM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87E6B60685;
	Thu, 10 Dec 2026 03:05:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vkCgVBybHmj7; Thu, 10 Dec 2026 03:05:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B534560821
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796871945;
	b=gynAh/4mfkMYmsiwP6F9Tm/u50LNK+FA8h+KlT7nzPxGHClTzr8xYplPipqdV4z3z6sP
	 WFec5w4uE0IzW4ku1N7G+Y6jlan8fDhVoIyrcYPIFONgqFT0s2JYby9bJcXc+F4hQZ94O
	 Oj8drCHhIu5JX9rdEec4xMsqhqlWeZkXpGypuoqKHllJcU06WrIZyP2MyYu5feR/1jVxv
	 fN4NDSWtZAuiOJtxcysyBhT4En8Vk6svhFK+loIt61MLucdFIf/Zs1KXI78RQGOeLEmMB
	 MqTen0WRaz2OsKm/gRwW+hsZJRabsLvgjSXmqzgwiL2dZy18OBVKEf64BTouyYYatow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796871945;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=10LG3yASJcIB83WLygDKqBMc3xudooiUqgcAXiQunQc=;
	b=W5xElqgejoe/+mapwcNedVsxg7D8WekqpjGqioQGkdLHNtuIKGjnd1V2OyD69g1w31WY
	 G2buSm3Bsq3U6euGIqG7qM8dUyAmi0amRU3fdg1sdrGg64kzAM3/mLBnbsja/JyhGSp1W
	 WW/kYR+o5QGlkcbLj9ToUir/MCznJYt08F3YUViZkFyWUiQOuVGC4b6y5G+TD5j4eJQ9L
	 wvGys7IpWRCUj2iO1gePTcMOggkpkNyDmRUrTdUPZi/ED5Jur4eq7WLreCiOqqLU6V0IW
	 z6Wdvi6Ivi9czM0PEgdydWWsxLifiyT3I9RNmoy5zNghfUr1DydMmkWl18Q2+LU0RKA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796871945;
	bh=10LG3yASJcIB83WLygDKqBMc3xudooiUqgcAXiQunQc=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=hXafKuewXzh5qj6mkEcH2BPzsZPLWDlzHDU/320R6oGm0Cr2pG1L4YGhCTamVdsBI
	 i6LDsSBbna72ahIARg1otDeOF1a9v9N4vSALzwEJtcq9/SC/PARZVPkBW/hC/w9LYf
	 xg2qCpRGBddmfg8qyugcaF0MB3KrXxLJgHf/2h/XU/H3cPpPlYAMvKqkadZCTDSZkY
	 YZB3iIlWoV0rU/TffTblLw+WZUvOi/E0yBj/ENJMAnHS2uif2hWXRcSx0qKqVoaQl3
	 9RyVTPLM8s22XCBWGXY9HChia2+01SaAmydxP8wx2LczNxWdyhDcrNkvwVz1wXkedu
	 yn/ruQhQFLE3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B534560821;
	Thu, 10 Dec 2026 03:05:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A31E372
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:05:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 20528810E1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:05:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JNF-dr5rSCsm for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 03:05:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0BEAE80C87
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=WC2VwmfM
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0BEAE80C87
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:05:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D0D0C62225;
 Thu, 10 Dec 2026 03:05:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E4DF1F00A04;
 Thu, 10 Dec 2026 03:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796871940;
 bh=10LG3yASJcIB83WLygDKqBMc3xudooiUqgcAXiQunQc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WC2VwmfMOqloWdxAu3p2UU68d/sz+alkZD3ase4hAiKVv5wp5i/1dpLKGwz/Q+t8/
 Wr6KX3twVnGIo73zC4k83uCCBecMlROx+H1zp25Fz6jFSrm/JfvPvd8bO+uApPQE9D
 /qlNK9D9ZjDBT+WTOnrqr4FL0P5YjN7GJBqoEALv/D0UXPvEdxS61KLsAUw0/iSrSo
 C9iKgQ6q2WBJoPQV2beRBjka3zxq1zjMyO/3BWlp7xuO/+hpiHjAZMzX5qy/fQx7jL
 2nx4U+h2cXp0dGoLSQVg6fi5A40DRj8y3ywdjkmVD15TLqfbUyK/Zctz70WltDQM5H
 ydCxmoJtVeoVw==
Message-ID: <sashiko-outbox-260021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 2/3] RDMA/irdma: Wait for reset completion
 before releasing memory
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209030522.1257086-3-jmoroni@google.com>
References: <20261209030522.1257086-1-jmoroni@google.com>
 <20261209030522.1257086-3-jmoroni@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 03:05:40 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] RDMA/irdma: idpf_remove() and idpf_shutdown() stall 30s on
  reset_comp
- [Medium] RDMA/irdma: ig3rdma_core_probe() deadlocks 30s on device_lock
  during reset
--

commit 9c8f5bc4739cd0f31f4df4d99e610f997abe6847
Author: Jacob Moroni <jmoroni@google.com>

RDMA/irdma: Wait for reset completion before releasing memory

This commit makes destroy-related CQP commands wait up to 30 seconds for
the idpf AFTER_RESET event when a reset is pending, returning success once
the hardware reset completes instead of failing immediately or releasing
DMA-accessible memory early.

> diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infiniban=
d/hw/irdma/ig3rdma_if.c
> index b3e49e5bef104..f7f91c8fd82af 100644
> --- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
> +++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c

[ ... ]

> @@ -182,6 +184,9 @@ static int ig3rdma_core_probe(struct auxiliary_device=
 *aux_dev,
>  	if (err)
>  		goto err_cfg_rf;
> =20
> +	/* idpf supports "reset done" notification */
> +	rf->hw_reset_wait =3D true;
> +
>  	err =3D irdma_ctrl_init_hw(rf);
>  	if (err)
>  		goto err_ctrl_init;

[Severity: Medium]
Can setting rf->hw_reset_wait before idpf_idc_vport_dev_ctrl() cause a
30-second deadlock on device_lock(&aux_dev->dev) if a CQP command times
out during probe?

ig3rdma_core_probe() runs with device_lock(&aux_dev->dev) held and
synchronously registers the vport IB device via idpf_idc_vport_dev_ctrl()
-> ig3rdma_vport_probe() -> ib_register_device().

During registration, ib_mad_port_open() allocates a CQ and creates a GSI
QP.  If a CQP command times out there, irdma sets rf->reset, queues
vc_event_task, and the error unwind destroys the CQ/QP and waits on
rf->reset_comp:

CPU0 (probe)                      CPU1 (vc_event_task)
------------                      --------------------
device_lock(&aux_dev->dev)
ig3rdma_core_probe()
  rf->hw_reset_wait =3D true
  ... -> ib_mad_port_open()
    create_mad_qp() timeout
      rf->reset =3D true
      queue vc_event_task
    ib_free_cq()
      irdma_wait_hw_reset()       idpf_vc_event_task()
        wait(&rf->reset_comp)       idpf_init_hard_reset()
                                      idpf_idc_issue_reset_event()
                                        device_lock(&aux_dev->dev)
                                          <-- blocked on CPU0

idpf_idc_issue_reset_event() takes device_lock(&aux_dev->dev) to send
IIDC_RDMA_EVENT_WARN_RESET before triggering the hardware reset, so
rf->reset_comp only wakes after the 30-second timeout.  The unwind then
frees CQ/QP DMA memory before the hardware reset has even started.

[ ... ]

> @@ -211,6 +216,7 @@ static void ig3rdma_core_remove(struct auxiliary_devi=
ce *aux_dev)
>  	struct iidc_rdma_core_dev_info *cdev_info =3D idc_adev->cdev_info;
>  	struct irdma_pci_f *rf =3D auxiliary_get_drvdata(aux_dev);
> =20
> +	complete_all(&rf->reset_comp);
>  	idpf_idc_vport_dev_ctrl(cdev_info, false);
>  	irdma_ctrl_deinit_hw(rf);
>  	ig3rdma_decfg_rf(rf);

[Severity: Medium]
Is calling complete_all(&rf->reset_comp) in ig3rdma_core_remove() too late
during idpf_remove() and idpf_shutdown()?

Both paths set IDPF_REMOVE_IN_PROG, cancel adapter->vc_event_task, and
then call idpf_vc_core_deinit():

drivers/net/ethernet/intel/idpf/idpf_virtchnl.c:idpf_vc_core_deinit() {
    ...
	idpf_deinit_task(adapter);
	idpf_idc_deinit_core_aux_device(adapter);
}

idpf_deinit_task() removes the vport auxiliary devices synchronously
(ig3rdma_vport_remove() -> irdma_ib_unregister_device()) before
idpf_idc_deinit_core_aux_device() calls ig3rdma_core_remove().

If rf->reset is already set without rf->hw_reset_done, or a destroy CQP
command times out during ib_unregister_device(), idpf_vc_event_task()
exits immediately because IDPF_REMOVE_IN_PROG is set.

Neither IIDC_RDMA_EVENT_AFTER_RESET nor ig3rdma_core_remove() can then
wake rf->reset_comp.  Teardown stalls for 30 seconds per PCI function or
VF, bypassing idpf_shutdown()'s 500 ms timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209030522.1257=
086-1-jmoroni@google.com?part=3D2
