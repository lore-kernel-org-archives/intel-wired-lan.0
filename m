Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31ED8606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 01:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LfA7O391;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I+Zh4x1e
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DE724051C;
	Thu, 10 Dec 2026 01:25:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kqiP_b_tFVmD; Thu, 10 Dec 2026 01:25:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F13324053C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796865900;
	b=m12m7XWwSjrPdf2gI5c7iXIBspdz4dIYCtJ/cJnTzSxmX8XOWPquLZ9PAtq8aQ2YXbrY
	 K4JnjsNdmyHaI9VYKF56nMRucKbV61bvO2AA9Rh5Vl1FMeoMSBVXb3VIFdldBDnCsZVqi
	 m69cw+RXAi7XL+hRUtKKtVmOOr2sk/dhwNgF6gJDTZ1XIfQDI9Fb1vSfrMJfigjQLmgmZ
	 jCMWVmwWAqisSB6ntc0luA+zY418opx6c05JzbdQ/RyzbbVLgc7tjxbNqOffRnZWW1jwo
	 i05Llp02SGqB5JEJ5/HurzrREw1FqmDNg0PuhlEizMUEetXuhTMKFOQCMIx3Ji5VDaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796865900;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2joPOqrZ3ufIhyvEBw+Gto+lR+NZvN7rQtws95Er44U=;
	b=Z7L4Dp13MpnlSarLydP+vaaGV1JoTWgMdB/Yjggv7cRzdedfR6fNa65WzYJL8lMKCDds
	 MYDcTB7g3jhP+RY2P+KfZ41b6EMkUBG62APz3UFfOhg3eLnu6SbTl5vNX+/FnYy8E1i0r
	 uObBNxQatiXfgxJjjH/zHhLLtepKNFb+g/YC0RNjGiFtaVimHuEf02vbKqaVqzVtbqsdt
	 XgQ9P8X+eJ9OCTd0fuEHEPh7Ie1W/NV4KIBil/MN1009NWVlCqD2YzZZQ8mf1rFP7CZsX
	 lrjnpBFIYwoeO6HBGEj2XBe6PgEQsU/v52V8Ec0z3ILhLTIT+o4+4niVW7ZSpAGKZ7A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I+Zh4x1e;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796865900;
	bh=2joPOqrZ3ufIhyvEBw+Gto+lR+NZvN7rQtws95Er44U=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LfA7O391usdPihijJBIuJj5YvvWrgY2LW7USHdnInhCX6xFCpFVFIQHVuOH+mbUrT
	 UtsiTcMS/8vk3mET59tobGf3tK2D5lvtJiSXQGjPSbLmw1S426NdWXZj29U7EcSAvD
	 7/N9T800vP2yiySHZqEg4pDcS2DmMdLvL82juHn531kgeTPMap+r6ZujmxpT73howf
	 YoHtWQRs85EIj6m6O73ejebmOjqAjkSZRXb2xvNY+LKsFylXz6fhN4zIu9chfXbgi8
	 h0kXlwT9Pbnr0B+wvCUZ4q1a/9uuWTbwLZkZEB8r1jzEBLAZlDzaXAgZCD/ql6oXf2
	 SPvApZOiiU+oA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F13324053C;
	Thu, 10 Dec 2026 01:24:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7AE2925E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:24:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7817D4053C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:24:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YWrNKF34p7CK for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 01:24:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 53AE44051C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::545"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::545; helo=mail-pg1-x545.google.com;
 envelope-from=3ap8zawykdy8vfytjfrzzrwp.nzxtyepw-htcpo-wlywtded.zdfzdw.zcr@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=I+Zh4x1e
Received: from mail-pg1-x545.google.com (mail-pg1-x545.google.com
 [IPv6:2607:f8b0:4864:20::545])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 53AE44051C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:24:56 +0000 (UTC)
Received: by mail-pg1-x545.google.com with SMTP id
 41be03b00d2f7-cdb45b4ed6bso141589a12.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 17:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796865896; x=1797470696; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2joPOqrZ3ufIhyvEBw+Gto+lR+NZvN7rQtws95Er44U=;
 b=I+Zh4x1e9/WNVaCzfStbgQG0sQe57KEoVeZzJrWoMUd6RtScwYIpV562qYL+MTpH8U
 2g1JEMjBypC/x+lzqqICYPuynXuiCuB8L5a4pSGnNXTFWNWNgM62MPZTJqtQQWxDFll7
 Bu9aBXbBZHNh7IZC7f6ImrF6EGK5Mm+vNsb5ACghEivyCNcqT+5fjvd706WrjsyCpCDL
 8RAL1voSJT71HdjK6aBEHHMQ11BMAUnrn4wiGQVDoDLesJP9i6GN7ACdDC1nFIv6+tyi
 pWCqhQrHYSA/Ykw3Pbp5s5jFhLYgjY+INLXtuVNw3dWIotadNWXna0ZAk/FY/aoaVYDz
 /fiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796865896; x=1797470696;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2joPOqrZ3ufIhyvEBw+Gto+lR+NZvN7rQtws95Er44U=;
 b=v/THs7eweCkT3JW9NndB+DtNjWCdO4LucEifM6FxGji+/WTbtGinVt9k8Lro2oTJ/7
 VOhm3moRALIouVWcf0zF1LLXh2o8kxZxGbjyCZET28J3yFzkK1IDO+z5lVnGD4072WWh
 LxybEvDRKcU7ef7cMMCadnfUfRZMiT8XdEdgkdNqnzrLlABGxYmA3vWqfNnAs2tOtdLs
 0Oe4tCZAW/AKZnqSK7OVaS6JetUl4GDIE+Cv6JqcVg/eNro344shb8jRPTm/RhWv8z0J
 15sslAm0T4VN36vpHl+lxoLRtYApF8n/P5YwfNCr+7zrKLMGYCveQzDZErbU0C/xLBRS
 CebA==
X-Forwarded-Encrypted: i=1;
 AL+hErHNo0eQ85KU58u1ktamL0wEp1Tr5vpfbGetUkKmAmZKyKj0/jBQGCZe3RxjrF3yYv0736g2gmA/9TGc6xTyVM4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEMycQs4JhIKL4AvJiUHqKJv/zZYbEWcciLWcskSA0H6zxk+KNR
 b65PsSQnzqVI1h4x3TBFGf138ZGu39Q33gD3J3GNCVo5MRTukqOW6cIufi0u7tQqzmSHK9swa9B
 tUjb+og==
X-Received: from pjee8.prod.google.com ([2002:a17:90b:5788:b0:3b3:f122:a04])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2d4f:b0:3ad:ce24:acfa
 with SMTP id 98e67ed59e1d1-3b86f361d9dmr4884920a91.20.1796865896001; Wed, 09
 Dec 2026 17:24:56 -0800 (PST)
Date: Thu, 10 Dec 2026 10:24:55 +0900
In-Reply-To: <95c1890b-51f1-435e-a373-e81c5d080f1f@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207090747.2862150-1-kuniyu@google.com>
 <95c1890b-51f1-435e-a373-e81c5d080f1f@intel.com>
Message-ID: <axn9Y40ME6zUAApg@google.com>
Subject: Re: [PATCH v3 iwl-next 0/5] idpf: Avoid IOVA exhaustion under DMA-FQ
 IOMMU.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Brian Vazquez <brianvv@google.com>, 
 David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
 Kuniyuki Iwashima <kuni1840@gmail.com>, intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="us-ascii"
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
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 17:38:43 +0100, Alexander Lobakin wrote:
> From: Kuniyuki Iwashima <kuniyu@google.com>
> Date: Mon,  7 Dec 2026 18:07:13 +0900
> 
> > Under an IOMMU DMA-FQ domain, page_pool keeps Rx pages DMA-mapped
> > until they are returned to the pool.
> > 
> > With many concurrent TCP flows, packets waiting in receive and
> > out-of-order queues during retransmissions pin thousands to
> > millions of payload pages in sockets, exhausting the 32-bit IOVA
> > space and causing alloc_iova() contention and Rx drops.
> > 
> > When running tcp_stream with 100000 flows,
> > 
> >   # tcp_stream -6 --suicide-length=2000 --min-rto=5 --num-threads=256 \
> >     --test-length=30 --num-flows=100000 --num-ports=20 -B 65536
> > 
> > on the server side, Rx payload pages pinned in socket queues saturate
> > the 32-bit IOVA window, causing every subsequent DMA mapping (including
> > Tx in idpf_tx_splitq_frame()) to contend on alloc_iova(), and perf
> > shows heavy contention with 13.8M dropped packets:
> > 
> >     21.62%  switchto-defaul  [kernel.kallsyms]   [k] queued_spin_lock_slowpath
> >             |
> >             ---queued_spin_lock_slowpath
> >                _raw_spin_lock_irqsave
> >                alloc_iova
> >                alloc_iova_fast
> >                iommu_dma_alloc_iova
> >                __iommu_dma_map
> >                __iommu_dma_map_phys
> >                iommu_dma_map_phys
> >                dma_map_phys
> >                idpf_tx_splitq_frame
> >                dev_hard_start_xmit
> >                sch_direct_xmit
> >                __qdisc_run
> > 
> >   # ethtool -S eth1 | grep -E 'ingress_drop3|rx-hsplit'
> >      rx-hsplit: 92006
> >      rx-hsplit_hbo: 393
> >      ingress_drop3.packets: 488310980   # before neper
> >      ingress_drop3.bytes: 1989178010650
> > 
> >      rx-hsplit: 27779097
> >      rx-hsplit_hbo: 611
> >      ingress_drop3.packets: 502138587   # after neper
> >      ingress_drop3.bytes: 2046991419840
> > 
> >   # dmesg
> >   [ 1291.279869] idpf 0000:01:00.0: Using 56-bit DMA addresses
> > 
> > On the client side, we can see many retransmissions, and the
> > throughput is 161 Gbps w/ 200G NIC.
> > 
> >   remote_throughput=161031856462
> > 
> >   TcpInSegs                       19235891           0.0
> >   TcpOutSegs                      225122216          0.0
> >   TcpRetransSegs                  20767366           0.0
> > 
> > This series fixes the issue by using a coherent DMA buffer for
> > fixed-size Rx headers and allowing page_pool pages to be unmapped
> > early in idpf once active DMA mappings exceed a per-queue threshold:
> > 
> > Patch 1 refactors idpf_rx_post_buf_desc() to reuse
> > idpf_rx_update_bufq_desc() ahead of the DMA changes.
> > 
> > Patch 2 allocates a coherent DMA buffer array per buffer queue
> > for Rx header split when an IOMMU DMA domain is active on a
> > DMA-coherent device without XDP, copying headers into napi_alloc_skb()
> > to avoid header page pinning and per-packet IOMMU mapping churn.
> 
> I wanted to introduce a coherent buffer array in libeth. The problem
> is that this actually doesn't play with XDP and as you can see, this
> involves a lot of branches.
> I wouldn't really limit this to one driver as ice also has header split
> and uses libeth, also mlx5 uses the same approach with a coherent array
> for headers.
> 
> I can't currently say right away how to make this work with XDP as it
> relies on mem_type which must be the same for the entire
> xdp_buff/xdp_frame, both the header and the frags. Maybe we could
> introduce a new flag which would indicate the header of this
> buff/frame is from a coherent pool and should not be freed?
> 
> OR
> 
> you can make a new Page Pool "memory provider" which will allocate
> a coherent array right away, presplit it, and use PP cache all the
> time without allocating/freeing/mapping/unmapping anything. Drivers
> could opt-in using a page_pool_params flag or so. This would be even
> more universal as you wouldn't have to mess with anything else --
> xdp_buff/xdp_frame can mix buffers from different pools (not sure
> about providers stuff) and libeth would also work right away (and
> it has a separate function to create a page_pool for headers, so you
> could opt-in there).
> 
> I don't currently have much time to play with this unfortunately,
> but if you'd like to, that would be nice.

Both ideas sound interesting!  I'll give it a shot after this
series :)

One concern with a fixed-size coherent pool passed directly to
napi_build_skb() is that 100k sockets pinning skbs would still
exhaust the pool unless we copy headers and recycle slots
immediately (like mlx5 does).

> 
> Does this particular issue (head page pinning) play sufficient role
> in the overall picture or this could be postponed for now?
> 
> If it's critical, another quick fix would be to use napi_alloc_skb() +
> memcpy() in case of no XDP program, then you could recycle the header
> buffer right after building an skb and it wouldn't be anyhow related
> to it -- basically what your patch does, but without a separate array.
>

Yes, it is critical.  With 100k flows sharing 4 header slots (1024B
truesize each) per 4 KiB page in hdr_pp, a single stalled flow pins the
entire 4 KiB page and its IOVA, and header pages alone can still exhaust
the 32-bit IOVA window.

Since this is urgent for us, I considered the quick fix too and picked
the coherent array first to keep header ring IOVA smaller and avoid
hdr_pp alloc/recycle.

Still, I'm happy to switch to napi_alloc_skb() + memcpy() + immediate
recycle in libeth (which also cuts skb head truesize from 1024B to
512B and avoids duplicating the Rx path in idpf).


> > 
> > Patches 3-4 annotate concurrent accesses around pp_magic and add
> > opt-in page_pool early DMA unmapping (page_pool_enable_dma_unmap(),
> > page_pool_dma_mapped_pages(), and page_pool_dma_unmap_netmem()).
> > 
> > Patch 5 enables early DMA unmapping for idpf Rx payload queues
> > without XDP on DMA-coherent devices under IOMMU_DOMAIN_DMA_FQ.
> > Normal page_pool DMA caching is kept while active mappings remain
> > at or below a per-queue threshold (splitting a 2G IOVA budget
> > across all vports), and pages above the threshold are unmapped once
> > their descriptors complete.
> 
> This also looks like any driver can suffer from this? Is there any way
> maybe to make this more generic?

Our internal NIC driver also migrated to page_pool around the same
time and hit the exact same issue under DMA-FQ IOMMU.

Patches 3-4 are already generic in page_pool.  Doing the unmap tracking
inside page_pool itself is tricky when pages are shared across multiple
descriptors via page_pool_alloc_frag(), unless we stop splitting pages
and inflate truesize.

I can move Patch 5's tracking/unmapping into libeth so both idpf and
ice share it.  Does that sound good for v4?

Thanks !


> 
> > 
> > With this series on the same 100k-flow workload, server-side Rx
> > drops fall from 13.8M to ~460K (steady state), client retransmissions
> > drop by ~8x (from 20.8M to ~2.5M), throughput recovers from 161 Gbps
> > to 177 Gbps mean with zero 56-bit DMA fallback, and single-flow
> > same-CPU tcp_stream (1 queue) shows no regression (97.35 Gbps vs
> > 97.35 Gbps baseline, compared to 68.49 Gbps / -29.6% with v1).
> > 
> > Note: Two pre-existing Rx header split overflow fixes (in
> > idpf_rx_hsplit_wa() and idpf_rx_rsc()) are sent separately to
> > iwl-net:
> > 
> >   https://lore.kernel.org/intel-wired-lan/20261207025251.1774574-1-kuniyu@google.com/
> > 
> > 
> > Changes:
> >   v3:
> >     * Patch 2
> >       * Clear HSPLIT_COHERENT on bufq and rxq when releasing queues
> >     * Patch 4
> >       * Add ____cacheline_aligned_in_smp to dma_unmap_cnt
> >       * Order dma_unmap_cnt before pool teardown with smp_mb__after_atomic()
> >         and atomic_read_acquire()
> >       * Return an error code from page_pool_enable_dma_unmap()
> >     * Patch 5
> >       * Estimate num_bufqs from the current vport and num_alloc_vports
> >         instead of iterating adapter->vports
> >       * Skip early DMA unmapping on untrusted PCI devices
> >       * Check return value of page_pool_enable_dma_unmap()
> > 
> >   v2: https://lore.kernel.org/intel-wired-lan/20261205125237.2290932-1-kuniyu@google.com/
> >     * Replace v1's unconditional DMA unmapping (page_pool
> >       dma_sync_for_cpu and libeth fq.no_dma_map patches, which
> >       regressed single-flow throughput by ~30%) with opt-in
> >       page_pool early DMA unmapping (patches 3-4) and
> >       threshold-based unmapping in idpf (patch 5)
> >     * Coalesce contiguous payload frags and count dropped EOP
> >       frames against NAPI budget in idpf_rx_splitq_clean_skb()
> >       (patch 2)
> > 
> >   v1: https://lore.kernel.org/intel-wired-lan/20261202065737.207610-1-kuniyu@google.com/
> > 
> > 
> > Kuniyuki Iwashima (5):
> >   idpf: Reuse idpf_rx_update_bufq_desc() in idpf_rx_post_buf_desc().
> >   idpf: Use coherent DMA buffer for Rx header split without XDP.
> >   netmem: Annotate data-races around pp_magic.
> >   page_pool: Allow drivers to unmap DMA before returning pages.
> >   idpf: Unmap Rx payload pages above mapped threshold under DMA-FQ
> >     IOMMU.
> > 
> >  drivers/net/ethernet/intel/idpf/idpf_txrx.c | 579 +++++++++++++++++---
> >  drivers/net/ethernet/intel/idpf/idpf_txrx.h |  29 +-
> >  include/linux/mm.h                          |   4 +-
> >  include/net/page_pool/helpers.h             |  26 +
> >  include/net/page_pool/types.h               |  16 +
> >  net/core/netmem_priv.h                      |   8 +-
> >  net/core/page_pool.c                        | 124 ++++-
> >  7 files changed, 676 insertions(+), 110 deletions(-)
> 
> Thanks,
> Olek
