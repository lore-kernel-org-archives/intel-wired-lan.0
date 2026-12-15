Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65208606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 23:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=m7ecXw0Z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqQvePDi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3FC6A80F8C;
	Tue, 15 Dec 2026 23:42:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bZmae0McfeMr; Tue, 15 Dec 2026 23:42:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 527D581F4C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797378151;
	b=ln7WJ6n0fKD4xbyYXdQyo2zvknnIhmwBk5o/pJFjzG3t+9bHZJKOKpF3qikWx4w/Ytl2
	 I2lFPQReochzLhoiIgvuWb8m8aWkxhva8mmsUscBiXOpVyWBJvmRJCs3qHH5PgDSSBf2I
	 5ARbfTPGZHwObeCcvclkFeoI5CN0OTUEckAB3WEIfkpOcYI8FrGQ1CjudNOSMLIsi6Hn9
	 sNCPEh4ol/HPOxa8T1gP5IpF87FUL61HyU1Wr5+C4ppk0+j9RvjVYPA0LipA7nhtpd+3t
	 cGIWQZ4MMYlwoB34qBrgsBt/sXdcHWXkLRm80amlNghIYVk/UIY/UckjFMtQ4KnKlDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797378151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=tm+K5lN9Yjynzi9RvJafXUYUnqv7tc0jwxPWwfEcBYs=;
	b=Vgq+6U+Fkx0VpJEGqc+ByflRr1kDTaAuwna4+PVTIOvl1hdKjuxAh69SqTFX0UXfZorr
	 yDzN3nRvCICfb+xnVRfh1fmErIyHAqNQ28AFV8JL8YGiZuHv6kLUcnYmHndm9JcLCw9RO
	 7/ezcjngIx7/4Zpn64B2VVQTkT9krlNVg447yWSys5M7E5OlVI2WHz8XwmpNTgeCxbaX4
	 TPWyXAdLfkdy984rS1iXlvgW8mNLP72m8v9La75gjBvYtP1ZtycmeWB8tIucF1T3wzvQK
	 i1x9Lz0M0BLKgQQY0jcVk/BefnDrGoelCLnQnoflf0oZabXpqAUeQG+wXHr9SLCtWdg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797378151;
	bh=tm+K5lN9Yjynzi9RvJafXUYUnqv7tc0jwxPWwfEcBYs=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=m7ecXw0ZprIN5fYOb3d2MWrkt7C8/18AqHcJXaFndNbWkS+A6vrmJdqldPjVkVzPv
	 DIaaP3H7L/pmAh3S6Vk9eeURswex/gpHJFiX7Y3BmTWgpNDNOiz4SPjDrDqJm8v4S9
	 ctDX0Cxu8R40wvyUC5db4VTK6SK+TMf7Ar2gvwjYPW+fap3MeYvMFPuqbhCLbYu4Jj
	 ndRQCv5bP3sGow437UR+eJ153KZ2eAmhcBND55PmJEhEbeJJLppJWwbRLBZJ9gKeV6
	 yqCJNmPndlndKfRMQHKsvVv5gRCIex7bGSL03EEGjOk5ieXm4fGlujeHxe1bYrdtdG
	 Stfmx0HB2dMuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 527D581F4C;
	Tue, 15 Dec 2026 23:42:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 880AA105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:42:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6EDD3608BE
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:42:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dAHjxnJZXPd0 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 23:42:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5130F6089E
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fqQvePDi
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5130F6089E
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:42:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 92913609F4;
 Tue, 15 Dec 2026 23:42:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CAFC1F01565;
 Tue, 15 Dec 2026 23:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797378146;
 bh=tm+K5lN9Yjynzi9RvJafXUYUnqv7tc0jwxPWwfEcBYs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fqQvePDivwd/VgkZ7fBVQz+Kl0VdzArxCx9myzYpW9PUb20Pq2D68w5weobD51BBf
 KQF8gXQn2Q04dwQZvwX+sgsKm7XujcGgWmWYQNEsznxWbk1ocgj2nd2ny7G/V6kNqB
 mK+UB+uQELLGRg+jVESfnnAIE7TedxnOo32NQvLCH6hUt4za6jcI+R2Ev421NdXypP
 CkJh833zIQX04oet1T2nYQBrFAEShJ0AmyawJxymX5EDNWgBsjsB2VIC4uPj47AdZ+
 kr7X9A3HRGdtJ88D8MRwcrSfnVzsgHwy9Q9VLZG1529dFK9msAxf1HeCtqh69giGe9
 AHdZYSNFRZ2Iw==
Message-ID: <sashiko-outbox-271627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v3 2/3] RDMA/irdma: Wait for reset completion
 before releasing memory
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214234204.3449583-3-jmoroni@google.com>
References: <20261214234204.3449583-1-jmoroni@google.com>
 <20261214234204.3449583-3-jmoroni@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:42:25 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] RDMA/irdma: PBLE double-free in irdma_rereg_user_mr() during
  reset
- [Medium] RDMA/irdma: early hw_reset_wait in ig3rdma_core_probe()
  deadlocks reset
--

commit 39426e532ed607d53bcacc983a6b09f38b12c4a1
Author: Jacob Moroni <jmoroni@google.com>

RDMA/irdma: Wait for reset completion before releasing memory

This commit makes destroy-related CQP commands on idpf wait for the
AFTER_RESET event when a reset is pending and return success once the
hardware reset completes.  It also completes the wait early on
WARN_REMOVE or core removal when no reset has started.

> diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infiniban=
d/hw/irdma/ig3rdma_if.c
> index b3e49e5bef104..e7a88e0c135bb 100644
> --- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
> +++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c

[ ... ]

> @@ -182,6 +190,12 @@ static int ig3rdma_core_probe(struct auxiliary_devic=
e *aux_dev,
>  	if (err)
>  		goto err_cfg_rf;
> =20
> +	/* idpf supports "reset done" notification. Set the flag before device
> +	 * registration to ensure there is no window for a destroy and reset to
> +	 * occur without waiting.
> +	 */
> +	rf->hw_reset_wait =3D true;
> +
>  	err =3D irdma_ctrl_init_hw(rf);
>  	if (err)
>  		goto err_ctrl_init;

[Severity: Medium]
Can setting rf->hw_reset_wait before idpf_idc_vport_dev_ctrl() cause a
30-second self-deadlock and disarm rf->reset_comp for later destroys?

ig3rdma_core_probe() runs with device_lock(&aux_dev->dev) held (and inside
idpf_vc_event_task() during driver load or reset recovery).  When
idpf_idc_vport_dev_ctrl(cdev_info, true) registers the IB device,
ib_mad_port_open() allocates a CQ and then creates the GSI QP.  If
create_mad_qp() hits a CQP timeout, irdma_wait_event() sets rf->reset and
queues a reset, and the error path destroys the CQ:

ig3rdma_core_probe() [holds device_lock, in vc_event_task]
  rf->hw_reset_wait =3D true
  idpf_idc_vport_dev_ctrl(..., true)
    ... -> ib_mad_port_open()
      ib_alloc_cq()
      create_mad_qp()  [CQP timeout -> rf->reset =3D true, queues reset]
      ib_free_cq()
        ... -> irdma_wait_hw_reset()
          wait_for_completion_timeout(&rf->reset_comp, 30s)
            <-- stalls 30s; AFTER_RESET cannot run yet

Neither WARN_RESET nor AFTER_RESET can be delivered while
ig3rdma_core_probe() is stalled, either because vc_event_task cannot
re-run until probe returns or because idpf_idc_issue_reset_event() blocks
on device_lock(&cdev_info->adev->dev).

When the 30-second timeout expires, irdma_wait_hw_reset() calls
complete_all(&rf->reset_comp) while rf->hw_reset_done is still false.
Because add_client_context() ignores client->add() errors and returns 0,
ig3rdma_core_probe() still succeeds with rf->reset_comp permanently
completed before the hardware reset has started, so concurrent and later
destroys return without waiting for AFTER_RESET and can leak pinned MR
pages or free queue memory while hardware is still running.

[ ... ]

> diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/=
irdma/utils.c
> index 3efc4125bb59c..1017d5b2010f8 100644
> --- a/drivers/infiniband/hw/irdma/utils.c
> +++ b/drivers/infiniband/hw/irdma/utils.c

[ ... ]

> @@ -779,6 +841,13 @@ int irdma_handle_cqp_op(struct irdma_pci_f *rf,
>  	if (put_cqp_request)
>  		irdma_put_cqp_request(&rf->cqp, cqp_request);
> =20
> +reset:
> +	/* A destroy that fails because of a reset must wait for the reset to
> +	 * actually complete, but after that, is considered a success.
> +	 */
> +	if (wait_reset && rf->reset && irdma_wait_hw_reset(rf))
> +		return 0;
> +
>  	return status;
>  }

[Severity: High]
Can returning 0 for IRDMA_OP_DEALLOC_STAG during a reset cause a PBLE
double free and NULL pointer dereference via irdma_rereg_user_mr()?

irdma_rereg_user_mr() calls irdma_hwdereg_mr(), which submits a waiting
IRDMA_OP_DEALLOC_STAG.  Previously that failed immediately with -EBUSY
when rf->reset was set.  Now it returns 0 after AFTER_RESET, clears
iwmr->is_hwreg, and for IB_MR_REREG_TRANS proceeds into
irdma_rereg_mr_trans() -> irdma_reg_user_mr_type_mem().

For a non-contiguous MR, irdma_setup_pbles() allocates new PBLEs and sets
iwpbl->pbl_allocated =3D true, then irdma_hwreg_mr() fails with -EBUSY
because rf->reset is set.  On the free_pble error path,
irdma_reg_user_mr_type_mem() calls irdma_free_pble() without clearing
iwpbl->pbl_allocated, and ib_uverbs_rereg_mr() leaves the MR alive.

When irdma_dereg_mr() later runs on that MR, iwpbl->pbl_allocated is still
true, so irdma_free_pble() is called a second time.  For PBLE_LEVEL_2,
free_lvl2() set lvl2->leaf =3D NULL on the first free without clearing
lvl2->leaf_cnt, causing a NULL pointer dereference on leaf->addr (and for
PBLE_LEVEL_1, double-freeing PBLE bitmap entries).

Rejecting irdma_rereg_user_mr() early when rf->reset is set, and clearing
iwpbl->pbl_allocated after irdma_free_pble() in
irdma_reg_user_mr_type_mem(), would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234204.3449=
583-1-jmoroni@google.com?part=3D2
