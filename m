Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6556D606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 18:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dtatFrL9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4znfrxv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FD196067D;
	Wed, 30 Dec 2026 18:06:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wmNMUmltiDMJ; Wed, 30 Dec 2026 18:06:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 297B9606CE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798653975;
	b=FKhzqTLBC/lIM88tzmVUIXFMBrF4A2yjvNCx+04Vpoxuye7K1PCdRYH8HwNneVooBCWe
	 WW2PIgsF+fA+1Q1Fsw9BJfD6KJb+GUb6eVUDaC5fEV2Yt8DjMqHEVlteozxoLJK6IAoyf
	 H6QhOuI4ZiyG58ssVXR1zL0S8heXOnuYLvgfbwr4XHuVXQx+58Trvy4NeKTBIBBAx1Rit
	 v+GvBa78ChWKuaKgEJWm0wwsnL5ptsrhJD55/WjucszvzGNrWmKMvLuzTGFOU4KmDEPci
	 11u5yD3FZY/DWfnu1qUXMfPOHIsJyLaKOoQKXQnDU6XBEHtGGoluN2B5FwQ8h6sws+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798653975;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Ruvv/BFTO6/9pmsYXDlFVABJ0Uq5lai6BygA2Bunb8A=;
	b=DYQenCtojBt9UudgR98E4CsIeKQqD5MhkWZyCbK+v4NkJZ2ZZAZA7KMnR56Xchl9je3i
	 4Igv7H31CbJdyxA8MHa6u1k87FBgRtIx7UlmVZkyIPDFCkYYjv60dPn+049dtuDsfWjEF
	 91p6F015r02qt3Mt7SG04EyNOYToQWTy6AxFZWgjdESNkaRDACMbJP0VgFHwW3kZA1bIU
	 +sDR2tJkMFcc9b5X0nvq1U+1K0iUxGwmcaUxjUoezfM8iWSDzwD8xBIePwinOQsKMGaho
	 oMa+U0y03SbIFi1qjXjYUycqdXJYTkPrMMgtBreIeVOXvvt/DfVMF3wvAjKDnS46YCg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798653975;
	bh=Ruvv/BFTO6/9pmsYXDlFVABJ0Uq5lai6BygA2Bunb8A=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=dtatFrL9pF2HE9O4nZwUGeQeP78ur+lIloA8L7Q3Eu/EzZJ9QUVHodMJUg14cUIYE
	 05E4u+ROXWsBfJ1rIyLPwahQPQaHeT2kdKZqJY0Z6vpegNsj1U+9INbPM7q4pJVnKH
	 CbOgRiRjv4DAOsCyDVOKaoYCn5WC/VJGuAa1KaOD6i1HgAFYvhnPPpO3b3W1DScyvY
	 qjX8iQaDA39MFmya0FP0rkZ6Dg57TmdBxd1xIHMRmwmGRIfjUGn4I1W24QOb3xm2+q
	 vP8LabM5YmC27PHbuvpIAU4DeHm7u1aB4gtX1TQfm6+hLKmziWFZIilriLRFq2VgAG
	 qPIx4yjyhSa2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 297B9606CE;
	Wed, 30 Dec 2026 18:06:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B6ECD7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 392E740525
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D_XIdFS5tBFn for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 18:06:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E06304051A
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=l4znfrxv
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E06304051A
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 18:06:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2D698609D6;
 Wed, 30 Dec 2026 18:06:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D681F000C2;
 Wed, 30 Dec 2026 18:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798653969;
 bh=Ruvv/BFTO6/9pmsYXDlFVABJ0Uq5lai6BygA2Bunb8A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=l4znfrxvTml23XLmkaMflAapa/1dc2S/DaikUiHHbzWAas9vKi8qajhBHwPa6gi2l
 d97Tvu662g9onW2h5hm11AmT+tHH3D52CENBKiNfJUucQJl5UuLY+5nrHlxPGxxpZv
 OL8qcL2i9l8MVjY2p7ta6ESmJpvYaXIOg9H5vJzb5DhfR0DLMtMloBnltsOtjIixes
 ZIfA0fpf5n/0pVzVFL4FjOnOMsk3Ed5hQG2BdzNOQcHn+PWrC59z+qJr+Ur8YmXzl6
 usKyMBVjF/Yq6CltP+xqvpM9VunmtfwmcpvX6owxvDj7l6KPmP/44cBv/eUpUL6i7l
 iUSsOZZMFBIdA==
Message-ID: <sashiko-outbox-293168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 1/2] i40e: only enable and disable queues owned
 by the VF
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261229180318.585680-4-omermetekaya0@gmail.com>
References: <20261229180318.585680-2-omermetekaya0@gmail.com>
 <20261229180318.585680-4-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 18:06:09 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] i40e: unguarded ADq vsi_idx in i40e_vc_disable_queues_msg()
  stops PF LAN VSI
- [High] i40e: unsynchronized ADq VSI stop in disable_queues_msg() races
  with reset
- [Medium] i40e: i40e_vc_disable_queues_msg() ignores vqs bitmaps for
  ADq channel VSIs
- [Medium] i40e: i40e_vc_disable_queues_msg() drops ADq stop errors and
  skips on error
- [Medium] i40e: serial i40e_vsi_stop_rings() in disable_queues stalls
  PF service_task
- [Low] i40e: silent truncation of invalid VF queue bits returns 0
  instead of -EINVAL
--

commit b42723714eba87394557378f4d4ca49cd6adc930
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

i40e: only enable and disable queues owned by the VF

This commit clamps the queue bitmap walks in i40e_ctrl_vf_tx_rings() and
i40e_ctrl_vf_rx_rings() to vsi->alloc_queue_pairs, and adds a loop in
i40e_vc_disable_queues_msg() to stop ADq channel VSI rings via
i40e_vsi_stop_rings().

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers=
/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> index 708933cde7115..1ec1d757cd850 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> @@ -2549,11 +2549,12 @@ static int i40e_vc_config_irq_map_msg(struct i40e=
_vf *vf, u8 *msg)
>  static int i40e_ctrl_vf_tx_rings(struct i40e_vsi *vsi, unsigned long q_m=
ap,
>  				 bool enable)
>  {
> +	u16 num_q =3D min(vsi->alloc_queue_pairs, I40E_MAX_VF_QUEUES);
>  	struct i40e_pf *pf =3D vsi->back;
>  	int ret =3D 0;
>  	u16 q_id;
> =20
> -	for_each_set_bit(q_id, &q_map, I40E_MAX_VF_QUEUES) {
> +	for_each_set_bit(q_id, &q_map, num_q) {
>  		ret =3D i40e_control_wait_tx_q(vsi->seid, pf,
>  					     vsi->base_queue + q_id,
>  					     false /*is xdp*/, enable);
> @@ -2572,11 +2573,12 @@ static int i40e_ctrl_vf_tx_rings(struct i40e_vsi =
*vsi, unsigned long q_map,
>  static int i40e_ctrl_vf_rx_rings(struct i40e_vsi *vsi, unsigned long q_m=
ap,
>  				 bool enable)
>  {
> +	u16 num_q =3D min(vsi->alloc_queue_pairs, I40E_MAX_VF_QUEUES);
>  	struct i40e_pf *pf =3D vsi->back;
>  	int ret =3D 0;
>  	u16 q_id;
> =20
> -	for_each_set_bit(q_id, &q_map, I40E_MAX_VF_QUEUES) {
> +	for_each_set_bit(q_id, &q_map, num_q) {
>  		ret =3D i40e_control_wait_rx_q(pf, vsi->base_queue + q_id,
>  					     enable);

[Severity: Low]
Should out-of-range queue bits return -EINVAL instead of succeeding
silently?

i40e_vc_validate_vqs_bitmaps() still accepts any non-zero bit below
BIT(I40E_MAX_VF_QUEUES), so a non-ADq VF with 4 queues sending
rx_queues =3D BIT(4) and tx_queues =3D 0 now skips the loop and gets
aq_ret =3D 0 even though no queues were touched.

Other i40e virtchnl handlers and ice_vc_dis_qs_msg() reject invalid queue
IDs with -EINVAL / VIRTCHNL_STATUS_ERR_PARAM.  Validating the bitmap
against the VF's allocated queue count in i40e_vc_validate_vqs_bitmaps()
(or the sum across ADq TCs when vf->adq_enabled is set) would reject
invalid requests while keeping this per-VSI clamp for ADq.

[ ... ]

> @@ -2707,6 +2710,13 @@ static int i40e_vc_disable_queues_msg(struct i40e_=
vf *vf, u8 *msg)
>  		aq_ret =3D -EIO;
>  		goto error_param;
>  	}
> +
> +	if (vf->adq_enabled) {
> +		/* zero belongs to LAN VSI */
> +		for (i =3D 1; i < vf->num_tc; i++)
> +			i40e_vsi_stop_rings(pf->vsi[vf->ch[i].vsi_idx]);
> +	}
> +
>  error_param:
>  	/* send the response to the VF */
>  	return i40e_vc_send_resp_to_vf(vf, VIRTCHNL_OP_DISABLE_QUEUES,

[Severity: High]
Can this loop stop the host PF's main LAN VSI when a channel slot is
unallocated?

Index 0 in pf->vsi[] is always the PF main LAN VSI, which is why
i40e_del_qch() guards pf->vsi[vf->ch[i].vsi_idx] with a non-zero check on
vsi_idx.

An untrusted VF with ADq enabled (for example num_tc =3D 2, leaving
vf->ch[2..3].vsi_idx =3D=3D 0) can send a second VIRTCHNL_OP_ENABLE_CHANNELS
with num_tc =3D 4 and an invalid max_tx_rate > speed.  i40e_vc_add_qch_msg()
overwrites vf->num_tc before validating max_tx_rate and returns -EINVAL
without restoring vf->num_tc or resetting the VF.

A subsequent VIRTCHNL_OP_DISABLE_QUEUES then calls
i40e_vsi_stop_rings(pf->vsi[0]), stopping all Tx and Rx hardware queues on
the host PF main LAN VSI (or crashing with a NULL pointer dereference if
pf->vsi[idx] is NULL).

Checking vf->ch[i].vsi_idx !=3D 0 and pf->vsi[idx] !=3D NULL before stopping
rings avoids indexing the PF VSI.

[Severity: High]
Can the ADq ring-stop loop race with a concurrent VF reset or SR-IOV
teardown and cause a use-after-free on struct i40e_vsi?

i40e_vc_disable_queues_msg() runs in i40e_service_task() without holding
pf->switch_mutex or synchronizing against VF resets, and sleeps 50 ms per
TC in i40e_vsi_stop_rings().  Concurrent VF administration (such as
i40e_ndo_set_vf_mac()) or SR-IOV disable (i40e_free_vfs()) frees ADq VSIs:

CPU0 (i40e_service_task)          CPU1 (NDO VF reset / SR-IOV teardown)
i40e_vc_disable_queues_msg()
  vsi =3D pf->vsi[vf->ch[i].vsi_idx]
  i40e_vsi_stop_rings(vsi)
    msleep(50)
                                  i40e_free_vf_res()
                                    i40e_vsi_release(vsi)
                                      i40e_vsi_clear(vsi)
                                        pf->vsi[idx] =3D NULL
                                        kfree(vsi)
                                    vf->ch[i].vsi_idx =3D 0
    vsi->base_queue  <-- use-after-free

Depending on timing, CPU0 can also load NULL from pf->vsi[idx] and crash
on vsi->back in i40e_vsi_stop_rings(), or read the zeroed vsi_idx while
vf->adq_enabled is still true and stop pf->vsi[0].

[Severity: Medium]
Should the ADq channel loop respect vqs->tx_queues and vqs->rx_queues
instead of stopping every channel VSI unconditionally?

A VF driver using selective queue disable (such as DPDK iavf stopping a
single Tx queue on TC 0 with tx_queues =3D BIT(0) and rx_queues =3D 0) now =
has
both Tx and Rx rings torn down across all ADq traffic classes 1..num_tc-1,
disrupting unrelated traffic.

Slicing the bitmaps per TC using each channel's vf->ch[i].num_qps
(matching i40e_get_real_pf_qid()) and calling i40e_ctrl_vf_tx_rings() /
i40e_ctrl_vf_rx_rings() would stop only the requested queues and
directions.

[Severity: Medium]
Does calling i40e_vsi_stop_rings() here risk replying to the VF while ADq
hardware queues are still active?

i40e_vsi_stop_rings() returns void, discards -ETIMEDOUT from
i40e_vsi_wait_queues_disabled(), and skips waiting via
i40e_vsi_stop_rings_no_wait() when __I40E_PORT_SUSPENDED is set (for
example during DCB reconfiguration), so the PF replies with aq_ret =3D 0.

In addition, an error in i40e_ctrl_vf_tx_rings() or
i40e_ctrl_vf_rx_rings() jumps straight to error_param and leaves all ADq
channel VSIs running.

On the VF side, iavf_virtchnl_completion() immediately unmaps and frees
all Tx and Rx DMA resources upon receiving the DISABLE_QUEUES response,
which can cause DMA-after-free and IOMMU faults if ADq queues are still
active.

[Severity: Medium]
Can calling i40e_vsi_stop_rings() serially for each ADq TC stall
i40e_service_task() and time out VF teardown?

i40e_vsi_stop_rings() unconditionally sleeps 50 ms
(I40E_DISABLE_TX_GAP_MSEC) per VSI even when the rings are already
disabled, adding up to 150 ms per VIRTCHNL_OP_DISABLE_QUEUES message on a
4-TC VF.

Because iavf_close() waits only 500 ms for the reply, 4 concurrent ADq VF
closes already time out.  Worse, i40e_clean_adminq_subtask() handles up to
I40E_AQ_WORK_LIMIT (66) messages per pass, so repeated requests can stall
the PF service_task for nearly 10 seconds and starve sibling VFs.

Disabling the channel queues with i40e_ctrl_vf_tx_rings() and
i40e_ctrl_vf_rx_rings() (or batching the disable wait across VSIs) would
avoid the per-VSI 50 ms sleep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229180318.5856=
80-2-omermetekaya0@gmail.com?part=3D1
