Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581F2606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 15:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lnnGGzae;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z30828pR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3062E80BB8;
	Tue, 15 Dec 2026 15:31:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Li49xTVW0EV0; Tue, 15 Dec 2026 15:31:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4445480F46
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797348669;
	b=m22hYfsw+0VaKkvqNsWkEqz5eF/Iwpf3CvFYfs9qhYC/gaDT+0UOHwaSoJBcMkzBm60g
	 9fiufADmUY4ChchuxOAgrthx4eAFBoprBjRo/k5TmJCWn3ngJ6UDIvx+UKUjLo2iG5sDo
	 hSdpvv6q+iSxN1ApqEZ5ypEc8mCVfi+zd/Ae4DX8YR5FR4Ay/XkjeCONIGV9wNNmiJDHh
	 9HbCpucA/c8QVuDG9vSpt8L4yE1TNQmobyjFcIRvZ5hjBKXxL4kUMbaqi+ZwC/leAssf/
	 ShKGBaKpM2VOrjRxrWzs2iCjCSuDWFJso7S/NgrdLNVNGPUlUs3IQJ67fR46E0Z7I+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797348669;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=lwdqy0M7gaCctkFStFazKbK9GN5ZoLkoCGAf6SVbydY=;
	b=ULRoOfzE05GgtvGancXlPR69IdYw5Hj6T4JgVp7ujKKxAB5upG5VLHnMA0dER3HAYVqF
	 pa7yuTIVa2ad3Izyh1wTnjYd45Y49hgq0gzmUkrnn7+c6U8VD4iAz6XqTQ2i2fWclwo8B
	 ZP4hzaz2eI2omXjQ7DQAyzTyPzh2r8WNBluM5kDeH4/uhvfSeIaUUYYwAu5DfcCZ2S3zv
	 m6K9h1ysry9xoiUH5ayBE39IKxUd7C/2JRY04q3wf7stgUuTOlw6cSPY4xcHeJ2YuU1gl
	 C7eFQTNBfZZzpSvjx8lMzgyjVuElFB7SOolfd72D31wyYqBnlGT9ihc89QYDPNrwvAQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z30828pR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797348669;
	bh=lwdqy0M7gaCctkFStFazKbK9GN5ZoLkoCGAf6SVbydY=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=lnnGGzaee4GWw9eO0Kxj/IeM3yQMnhhwe8ko7Hpw0oMsCOVhEDFw1TazVXxblNxyx
	 RtgSVzfY/D7plnEDzMSd/3KM+2jbDuqD3s7IVpznumMSrM8eQiVQxCbheRM3avXti6
	 FUn1ziD2c6bv90lvvCNwS0K/Mn6VMksD+zWAdOSYjg3xalK7T903SeaQOWE6O9gjJ3
	 /XfBRnCcu9mIF1YQuLgDJ7+DTcBvNkIV0/f4BlJLCZw2zX9CKBLgwZUrCm1JT9b9vU
	 Yh9Z8uOP47e9zVYgJ1MB+htwK7TOicIZkcfLogFKw+zsQdiszqHTtzFH/+gO/lHdfR
	 Djh3p8UZrwpyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4445480F46;
	Tue, 15 Dec 2026 15:31:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0246713C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:31:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E874280F46
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:31:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2jG3yP4XHm2b for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 15:31:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42B4F80BB8
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Z30828pR
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 42B4F80BB8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:31:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C98C740994;
 Tue, 15 Dec 2026 15:31:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0AC1F00936;
 Tue, 15 Dec 2026 15:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797348664;
 bh=lwdqy0M7gaCctkFStFazKbK9GN5ZoLkoCGAf6SVbydY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Z30828pRd5PpQ/ucOh+XVhYhtGICe6RUu4U2JAF3hY1hdB7dEj9/LdIfpEArc8AQQ
 byj+HfM5bSrdeeJcEfqx7IZhdz6x5caGCzXwJFycStSf6BBLOqWaeDMc6/kZqdIA+j
 2ldZ1roXa+TovBylL+NYkLsluQDe+gOJCGMJ/YG6d+Kq39PdawmDdGbu5Ggb4xH9oL
 qOiFyBdft/L0BPCzC5AkDU6G68DC2vMgTMu2YRGht8aBYS03Vu9ANQOPjE/EEWGyXH
 PkRxD4B9aIkbfLn1Mco/0E/wW+OKy3zXN8NlkbJcx1jQ/SjovCo/OtUBLTVax30sh2
 EB9rr+CCUlMaA==
Message-ID: <sashiko-outbox-270963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v5 4/4] idpf: add flow-based XDP fallback for
 FWs without Tx FIFO support
To: "Alexander Lobakin" <aleksander.lobakin@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215150523.1754126-5-aleksander.lobakin@intel.com>
References: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
 <20261215150523.1754126-5-aleksander.lobakin@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:31:04 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] idpf: curr_tag and pending_mask corruption on split
  multi-buffer XDP Tx
- [Medium] idpf: unchecked 16-bit CQE tag causes OOB bit clear in
  idpf_xdpsq_poll_fb()
- [Medium] idpf: idpf_xdpsqs_put() leaks pending_mask and static key on
  remove race
- [Medium] idpf: silent 14-bit desc.len truncation in
  idpf_xdp_tx_xmit_fb()
--

commit 1948f0e3fd18ffe4334a5066b5b1940620e84826
Author: Alexander Lobakin <aleksander.lobakin@intel.com>

idpf: add flow-based XDP fallback for FWs without Tx FIFO support

This commit adds a flow-based scheduling Tx fallback for XDP on
firmwares that do not support queue-based (FIFO) Tx scheduling, using a
per-queue pending_mask bitmap and completion tags to handle out-of-order
completions.

> diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet=
/intel/idpf/xdp.c
> index 93d337cd2e248..c41559ef4cf36 100644
> --- a/drivers/net/ethernet/intel/idpf/xdp.c
> +++ b/drivers/net/ethernet/intel/idpf/xdp.c

[ ... ]

>  void idpf_xdpsqs_put(const struct idpf_vport *vport)
>  {
>  	struct net_device *dev;
> +	bool fb =3D false;
>  	u32 sqs;
> =20
> -	if (!idpf_xdp_enabled(vport))
> +	if (!idpf_xdp_enabled(vport) || !vport->num_xdp_txq)
>  		return;
> =20
>  	dev =3D vport->netdev;
> @@ -243,10 +296,22 @@ void idpf_xdpsqs_put(const struct idpf_vport *vport)
>  		libeth_xdpsq_deinit_timer(xdpsq->timer);
>  		libeth_xdpsq_put(&xdpsq->xdp_lock, dev);
> =20
> +		if (static_branch_unlikely(&idpf_xdp_fb) &&
> +		    idpf_queue_has(FLOW_SCH_EN, xdpsq)) {
> +			bitmap_free(xdpsq->pending_mask);
> +			xdpsq->pending_mask =3D NULL;
> +			xdpsq->curr_tag =3D 0;
> +
> +			fb =3D true;
> +		}
> +
>  		kfree(xdpsq->timer);
>  		xdpsq->refillq =3D NULL;
>  		idpf_queue_clear(NOIRQ, xdpsq);
>  	}
> +
> +	if (fb)
> +		static_branch_dec(&idpf_xdp_fb);
>  }

[Severity: Medium]
Can idpf_xdpsqs_put() leak pending_mask and leave idpf_xdp_fb enabled if
an XDP program is detached during device removal?

idpf_remove() sets IDPF_REMOVE_IN_PROG before acquiring rtnl_lock() in
idpf_vport_stop().  If ndo_bpf() detaches the program in that window,
idpf_xdp_setup_prog() clears vport->xdp_prog without tearing down the
XDP queues:

CPU0                              CPU1
idpf_remove()
  set_bit(IDPF_REMOVE_IN_PROG)
                                  idpf_xdp_setup_prog(..., NULL)
                                    xchg(&vport->xdp_prog, NULL)
  idpf_vc_core_deinit()
    ...
      idpf_vport_stop()
        idpf_vport_queues_rel()
          idpf_xdpsqs_put()
            !idpf_xdp_enabled()   <-- returns early, leaks resources

Because the loop already gates cleanup on idpf_queue_has_clear(XDP,
xdpsq), dropping the idpf_xdp_enabled() check here would let
idpf_xdpsqs_put() free pending_mask and decrement idpf_xdp_fb.

> @@ -276,6 +341,65 @@ static int idpf_xdp_parse_cqe(const struct idpf_spli=
tq_4b_tx_compl_desc *desc,
>  #endif
>  }
> =20
> +static u32 idpf_xdpsq_poll_fb(struct idpf_tx_queue *xdpsq, u32 budget)
> +{

[ ... ]

> +	for (done_frames =3D 0; done_frames < budget; ) {
> +		int ret;
> +
> +		ret =3D idpf_xdp_parse_cqe(&cq->comp[ntc].common, gen);
> +		if (ret >=3D 0) {
> +			__clear_bit(ret, mask);
> +			done_frames++;
> +
> +			goto next;
> +		}

[Severity: Medium]
Can an out-of-range completion tag cause __clear_bit() to write past
xdpsq->pending_mask?

idpf_xdp_parse_cqe() returns the raw 16-bit tag (0..65535) from the DMA
completion descriptor, while pending_mask is allocated with
xdpsq->desc_count bits in idpf_xdpsqs_get().  A buggy firmware or
untrusted host/VMM returning a tag >=3D xdpsq->desc_count would clear a
bit up to ~8 KB past the end of pending_mask and corrupt adjacent slab
memory.

Checking (u32)ret < xdpsq->desc_count before __clear_bit() would guard
against this.

> diff --git a/drivers/net/ethernet/intel/idpf/xdp.h b/drivers/net/ethernet=
/intel/idpf/xdp.h
> index 63e56f7d43e00..1a657feb6d5bd 100644
> --- a/drivers/net/ethernet/intel/idpf/xdp.h
> +++ b/drivers/net/ethernet/intel/idpf/xdp.h

[ ... ]

> @@ -21,6 +25,50 @@ void idpf_xdpsqs_put(const struct idpf_vport *vport);
>  u32 idpf_xdpsq_poll(struct idpf_tx_queue *xdpsq, u32 budget);
>  bool idpf_xdp_tx_flush_bulk(struct libeth_xdp_tx_bulk *bq, u32 flags);
> =20
> +static inline void idpf_xdp_tx_xmit_fb(struct libeth_xdp_tx_desc desc, u=
32 i,
> +				       const struct libeth_xdpsq *sq, u64 priv)
> +{
> +	struct idpf_tx_queue *xdpsq =3D libeth_xdpsq_to_sq(sq,
> +							 struct idpf_tx_queue,
> +							 next_to_use);
> +	struct idpf_flex_tx_sched_desc *tx_desc =3D sq->descs;
> +	bool last =3D !!(desc.flags & LIBETH_XDP_TX_LAST);
> +	u32 tag =3D xdpsq->curr_tag;
> +	u32 cmd;
> +
> +	if (tag =3D=3D U32_MAX) {
> +		__set_bit(i, xdpsq->pending_mask);
> +		xdpsq->curr_tag =3D i;
> +		tag =3D i;
> +	}
> +
> +	if (last)
> +		xdpsq->curr_tag =3D U32_MAX;

[Severity: High]
Can storing multi-buffer tag state in xdpsq->curr_tag corrupt packets
and pending_mask when a multi-buffer frame is split across flushes?

When libeth_xdp_tx_queue_bulk() fills bq->count to LIBETH_XDP_TX_BULK
mid-frame, libeth_xdp_tx_xmit_bulk() writes the leading non-LAST
fragments and releases xdpsq->xdp_lock while xdpsq->curr_tag is still
set.  If the queue is shared (vport->xdpsq_share), another CPU can
interleave a frame before the remaining fragments are flushed:

CPU0                              CPU1
libeth_xdp_tx_xmit_bulk()
  lock(&xdpsq->xdp_lock)
  idpf_xdp_tx_xmit_fb(frag0)
    __set_bit(i0, pending_mask)
    curr_tag =3D i0
  unlock(&xdpsq->xdp_lock)
                                  libeth_xdp_tx_xmit_bulk()
                                    lock(&xdpsq->xdp_lock)
                                    idpf_xdp_tx_xmit_fb(other_pkt)
                                      uses tag =3D i0, no set_bit(i1)
                                      writes EOP, curr_tag =3D U32_MAX
                                    unlock(&xdpsq->xdp_lock)
libeth_xdp_tx_xmit_bulk()
  idpf_xdp_tx_xmit_fb(frag1)      <-- sent as standalone packet

Hardware concatenates CPU1's packet onto frag0 and transmits frag1 as a
separate frame, while pending_mask and compl_tag tracking desynchronize.

Even without queue sharing, libeth_xdp_tx_xmit_bulk() truncates to free
descriptors via n =3D min(n, prep(xdpsq, &sq)), so dropping trailing
fragments on ring exhaustion leaves an unterminated non-EOP descriptor
and a stale curr_tag that concatenates the next packet onto the orphaned
fragment.

[ ... ]

> +	desc.len &=3D IDPF_TXD_FLEX_FLOW_BUFSIZE_M;

[Severity: Medium]
Can masking desc.len to IDPF_TXD_FLEX_FLOW_BUFSIZE_M silently turn
oversized AF_XDP Tx descriptors into zero-length descriptors?

Flow-scheduling descriptors only have a 14-bit buffer length field
(0..16383), whereas on 64 KB-page kernels xdp_umem_reg() allows UMEM
chunk_size up to PAGE_SIZE and idpf_xsk_pool_setup() does not cap it to
IDPF_TX_MAX_DESC_DATA.  An AF_XDP Tx descriptor with len =3D 16384 (or a
multiple of 16384) passes validation and is masked to 0 here, which can
cause malformed packets, Malicious Driver Detection faults, or Tx queue
stalls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215150523.1754=
126-1-aleksander.lobakin@intel.com?part=3D4
