Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF94606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 03:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7KURlhK+;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fi1myEvt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76CC040669;
	Mon,  7 Dec 2026 03:18:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Oie_Hxjl9zyb; Mon,  7 Dec 2026 03:18:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 948044067D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796613503;
	b=kYPmOOmLbaI9Y5wVuHFA0gL5LZfrrJl8S3AZytDLwhOuU/Ufwvp2iMBuSVcf+90EYeGm
	 3r+GPiKGH6mofOpGMFZFppw1JzhOQvYnynABPP6wDyRhglXdsG4ZStB0EJNU2FQR/PWfa
	 M0xTLzfdyPXGbmQLrTKD41rG++j5jL3+UufeWdirZLWnp/R84r9udjjV+05tr9Tw73E2P
	 +6SZ3ZCiO5kVXs1KwPnKOc6SufhK2dkogcsdc6Pav2yVDNxmFL1dP0zMu4EUHzQ2Rqcsz
	 GFhwSu8AKrZWB7SEiGyWlXV4twNJj1aw7h4vQiYBCaBQv8BVREVYWnYFbxVdMtDhpZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796613503;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qy3rEUmlbOBDgBAicX9nKqozCCxyzkP/XrEQ2sVBnwA=;
	b=E8P+Pr/+jI1/yq2SnKhbc+TZRFJG4QniuAeJajf/tIBjfjotHiqs5ziHvqjt0WPmq8Qf
	 xXnbZQIw4wb7cRqdPQeNPAXSp/08X8fFp/F5tO4OTHFFrqiLo7WHw0EvbeHsiiizh3Xqw
	 b9Y8MmwjaVyKRVuksqMvOKaz/udAi3ZMq/buSnszpk0KnuqXdEkhFgJpfNJBIiKA9/M4j
	 wkwfeDm7AU+BxS5SR+x6aXHAfsiMotVH/lgJVbaCn1rkIkk+3iE2V2pCZaFlAqw8HJnp5
	 CjFV4aBFo8NiyT5gJH+dhyXU85Eq5Jbccgb+EFGVbesctn88nX1eeRIv4iwheeey8gg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fi1myEvt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796613503;
	bh=qy3rEUmlbOBDgBAicX9nKqozCCxyzkP/XrEQ2sVBnwA=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7KURlhK+dvKSS2IioJL2wdmLcGmHrJgrNQk61BJQGgJy8yQwKBHZSV9PnIDubspMs
	 IZKoZzJPPm0SiRDkVFYMZ27LDAYXduin9qnWFyog/CCRmzRx/uUXKALWrl9uIp/hqM
	 TaxxIwge/Noq7nLy44T/qozSViIZHX4e/TUkBIRw/gfZdqtKLeh7snFNFqGM1xEWA+
	 wds6smTVCw4pUyzppGe9Waq83gWK6vlkldVTTfMAgp+1R787/xTCP8tCyyZeSKCQqM
	 vYfGmELb4ADQyMYOrmM1vPlk1dYuJ6BvRhCzu3JgLCA6vKBpAdGwOdbdnwp4rCCC3s
	 dcHu0raqJUFWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 948044067D;
	Mon,  7 Dec 2026 03:18:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 377EC1C6
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 03:18:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 34E344067D
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 03:18:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ex-Eoy_PqPWJ for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 03:18:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3ABA840669
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::645"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com;
 envelope-from=3fcuwawykd38nxql1xjrrjoh.frplqwho-zluhg-odqolvwv.rvxrvo.ruj@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=fi1myEvt
Received: from mail-pl1-x645.google.com (mail-pl1-x645.google.com
 [IPv6:2607:f8b0:4864:20::645])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3ABA840669
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 03:18:21 +0000 (UTC)
Received: by mail-pl1-x645.google.com with SMTP id
 d9443c01a7336-2f0a5868265so28357265ad.1
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 19:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796613500; x=1797218300; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qy3rEUmlbOBDgBAicX9nKqozCCxyzkP/XrEQ2sVBnwA=;
 b=fi1myEvtTMldQcu+BUi8FNEH3lMYyDNbXJFbJARgVv0l5EttcRP1sxItfJy/+nlkgY
 bWuNFscfTBn4sgm175OE24zzhbxmWlXTXCMERTg3YZ6jNOf+3yJoRYMPqSXw+SsEuiii
 jZbIJph/+5uH7EmwU78xDWwjtXgkjuBa70Sxk8spRlG8ydkK2XznOijcZgWtuZuZtgJf
 ipH5olmVMZ28QCvh+tXygVtc2BNyQl43K+bHn4NVsBTVSTSRta7OIFHGD+dB7yha4mdW
 HLSZLf8Alsvmk/m/82/t6lEgiL2S8GE5dtxSFjfl5G3fjF7iNU6Z/gdJnr0lAoZNm05U
 Rw3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796613500; x=1797218300;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qy3rEUmlbOBDgBAicX9nKqozCCxyzkP/XrEQ2sVBnwA=;
 b=cZJZdOqONe6SJB3mCUAPoexkZbAFd9R22WTrR5B+eYpuRzVss73JyBC1DjW1aTb/lr
 p26Ys8xC0lSVvjiiHKumprDHuge1/rdmVPAAUnyB6RRwJ8s7flheeqvMVDtBR9964J0m
 PsEucvW2gw2XSKSGi4BN7UNtZa+dGBTCWR06UMqixsLGRM8Rw4M+hQkOExMYoZForlSK
 z/L2dwjblOyFamwdVdJEGR5KpdmN0cvAMOT9+UGs/7kts5x1tMx3X8l/VUKB/mCBMxzA
 seCQSS4JLeUt/6CSYkwg2Nzaxwcbq7I1R0goXuSqmgEzkdAxazt2ko18C8fPy+OmEwP5
 L0DQ==
X-Gm-Message-State: AB4q+uEAgZUfdcz598ru+3dC8FQNHT58Koqet8+j+qwCHNk9cdD4ipcR
 HHIwlo40luoMbQnyhZYz1TpWxBRsWQzApPhz89wCgTjgB1fWyqz7iAVuxt6YtKC+j2Kqe9z9Yu0
 z/a50uA==
X-Received: from plbmg6.prod.google.com ([2002:a17:903:3486:b0:2ef:b30a:ec66])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:2f04:b0:2ed:294c:2b9c
 with SMTP id d9443c01a7336-2f1ba169eddmr75595425ad.51.1796613500128; Sun, 06
 Dec 2026 19:18:20 -0800 (PST)
Date: Mon, 7 Dec 2026 12:18:19 +0900
In-Reply-To: <sashiko-outbox-251556@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205125237.2290932-1-kuniyu@google.com>
 <20261205125237.2290932-6-kuniyu@google.com>
 <sashiko-outbox-251556@kernel.org>
Message-ID: <axYlNcjk1Z5mg8zi@google.com>
Subject: Re: [PATCH v2 iwl-next 5/5] idpf: Unmap Rx payload pages above mapped
 threshold under DMA-FQ IOMMU.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 13:16:29 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] idpf: use-after-free iterating adapter->vports in
>   idpf_rx_bufs_init()
> - [Medium] idpf: early DMA unmap before sync in idpf_rx_splitq_clean()
> --
>=20
> commit 7eb204337944ee9347e5afd898d0150f3523d291
> Author: Kuniyuki Iwashima <kuniyu@google.com>
>=20
> idpf: Unmap Rx payload pages above mapped threshold under DMA-FQ IOMMU.
>=20
> This commit adds threshold-based early DMA unmapping for splitq Rx payloa=
d
> pages in idpf when XDP is disabled on DMA-coherent devices under an
> IOMMU_DOMAIN_DMA_FQ domain.  It tracks active descriptor references per p=
age
> in a per-bufq ring and calls page_pool_dma_unmap_netmem() once all
> descriptors referencing a tracked page complete.
>=20
> > diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/=
ethernet/intel/idpf/idpf_txrx.c
> > index fb6a2ea25dc5d..a21f21cf66ec7 100644
> > --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>=20
> [ ... ]
>=20
> > @@ -869,6 +997,59 @@ static int idpf_rx_bufs_init(struct idpf_buf_queue=
 *bufq,
> >  	if (ret)
> >  		return ret;
> > =20
> > +	if (PP_DMA_INDEX_BITS && !fq.xdp &&
> > +	    !dma_dev_need_sync(&vport->adapter->pdev->dev)) {
> > +		struct iommu_domain *domain;
> > +
> > +		domain =3D iommu_get_domain_for_dev(&vport->adapter->pdev->dev);
> > +		if (domain && domain->type =3D=3D IOMMU_DOMAIN_DMA_FQ) {
>=20
> [ ... ]
>=20
> > +				idpf_for_each_vport(vport->adapter, v)
> > +					num_bufqs +=3D
> > +						v->dflt_qv_rsrc.num_rxq_grp *
> > +						v->dflt_qv_rsrc.num_bufqs_per_qgrp;
> > +				num_bufqs =3D max_t(u32, 1, num_bufqs);
>=20
> [Severity: Medium]
> Can iterating adapter->vports here race with vport teardown on a multi-vp=
ort
> adapter and trigger a use-after-free?

I'll stop iterating adapter->vports and use num_alloc_vports
instead in v3.

>=20
> idpf_open() reaches idpf_rx_bufs_init() holding rtnl_lock and
> adapter->vport_ctrl_lock.  On device removal, idpf_remove() ->
> idpf_vc_core_deinit() -> idpf_deinit_task() tears down vports sequentiall=
y
> via idpf_vport_dealloc() without holding either lock across vport
> destruction, while sibling netdevs are still registered.
>=20
> In idpf_vport_dealloc(), idpf_vport_rel() calls kfree(vport) before
> adapter->vports[i] is cleared to NULL:
>=20
> CPU0                              CPU1
> idpf_remove()
>   idpf_vc_core_deinit()
>     idpf_deinit_task()
>       idpf_vport_dealloc(...)
>         idpf_vport_rel(vports[0])
>           kfree(vports[0])
>                                   idpf_open(netdevs[1])
>                                     ...
>                                       idpf_rx_bufs_init()
>                                         v->dflt_qv_rsrc...
>                                           <-- use-after-free
>         adapter->vports[0] =3D NULL
>=20
> Dereferencing v->dflt_qv_rsrc on the freed sibling vport causes a slab
> use-after-free read.
>=20
> [ ... ]
>=20
> > @@ -3948,6 +4129,7 @@ static int idpf_rx_splitq_clean(struct idpf_rx_qu=
eue *rxq, int budget)
> >  		buf_id =3D le16_to_cpu(rx_desc->buf_id);
> > =20
> >  		rx_buf =3D &rx_bufq->buf[buf_id];
> > +		idpf_rx_buf_dma_unmap(rx_bufq, buf_id);
> > =20
> >  		if (!coherent_hdr && !rx_bufq->hdr_pp)
> >  			goto payload;
>=20
> [Severity: Medium]
> Should idpf_rx_buf_dma_unmap() run after libeth_rx_sync_for_cpu() instead=
 of
> before it?

It could touch a recycled page, so I'll check !pdev->untrusted
in idpf_rx_bufs_init().



>=20
> When entry->refs reaches 0, page_pool_dma_unmap_netmem() unmaps the page =
and
> clears netmem->dma_addr to 0.  On an untrusted DMA-coherent PCIe device
> switched to IOMMU_DOMAIN_DMA_FQ via sysfs, dma_dev_need_sync() starts fal=
se
> and flips to true on the first unaligned streaming mapping that uses
> swiotlb:
>=20
> CPU0                              CPU1
> idpf_rx_splitq_clean()
>   idpf_rx_buf_dma_unmap()
>     page_pool_dma_unmap_netmem()
>       dma_dev_need_sync() =3D=3D false
>       dma_addr =3D 0
>                                   idpf_tx_splitq_map()
>                                     dma_map_single()
>                                       swiotlb_tbl_map_single()
>                                         dma_reset_need_sync(dev)
>   idpf_rx_splitq_clean_skb()
>     libeth_rx_sync_for_cpu()
>       iommu_dma_sync_single_for_cpu(0 + offset)
>         swiotlb_bounce()  <-- corrupts unrelated memory
>=20
> When host PAGE_SIZE exceeds the IOMMU granule (for example, 64K pages wit=
h a
> 4K granule), sub-page offsets >=3D 4K land in allocatable IOVA PFNs rathe=
r
> than the reserved PFN 0.  If that PFN holds an active swiotlb bounce buff=
er,
> swiotlb_bounce() overwrites unrelated kernel memory.
>=20
> Moving idpf_rx_buf_dma_unmap() after libeth_rx_sync_for_cpu() and before
> rx_buf->netmem is cleared avoids syncing a cleared DMA address.
>=20
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205125237.22=
90932-1-kuniyu@google.com?part=3D5
