Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED79606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 01:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=eNNaJFeT;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gAtpE1pv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D78A80D05;
	Tue, 15 Dec 2026 01:20:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dktYPJttPUUb; Tue, 15 Dec 2026 01:20:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E811080D02
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797297639;
	b=VcoCuum+hIvgHOKA2axJjorhkOUJ+F7HnER08a1W9t6tWR9PT/UVXP6jfVC84H6CIFIK
	 cfYreoeL1BpJTYoI21AxYnGp6IOY9b31oig7L40BLMhhVNzQ63f2IARsocUd4LAi44pc4
	 UPl0cXlOZdQQVa0pNyMkRgNNR85drJuXKE7xVgDZ2IZh1zaCqgSHs6LRSnWihg9ruJfiv
	 J751yCttDbqFVdY8QNuwczc0hiW0VET2l/WE4+7W/3PWxGg8q9UxjJX2O1Ui/rIpzQpd4
	 zO3IWf6V9aO/5ew3QbFIQrfpbkgPdxzbIquMneFCS6Dbdex2KIYrQkiWxvuhfUx7DiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297639;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PV1hpcFR7F+PTaJ0gzzLArqTOjnTgVKTZ3rscXNlHD0=;
	b=HFDRJj2epL45Xs1IBRa8iqtIlkfUpBQEyHkoG5G2SqeWZPYSeS89nulhcdiAxmyOWD+w
	 6BaNsdUEN9U1TIsqicH5ldUl6NGQn+AwimoLn3RU7RCXWw2aDQ4TYx9AYrA45mpq284Lb
	 VyIF887L7p3/WRd3UotBasL9EbcuzomF821Bf+4SGDdYMCVnAdP3QfEbN5Y38j03LbU7x
	 bWAfc+I6ZGycxO+Em+2iIDAobL+XAjfQeyJyqUzUhvpbVJPUnosbUou28L/K2bl4OHnbG
	 PfjSLop1QHpfDXp2VxTr2VvkuzRUOJ6Gtl7MrcJqhpLSp2mWVkjaUwcMi7QvkFC7A6w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797297639;
	bh=PV1hpcFR7F+PTaJ0gzzLArqTOjnTgVKTZ3rscXNlHD0=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eNNaJFeTCGOUykLtbmrkaF4CuWLfzvHdWwHzImICekHfUEa9J4dVe4qSK4dN/63uD
	 UWLtsKx30jGRZ+ASPiKMpVKpRKVYM12Zfq+dcn7syr40xOT8puv0lU6JF0IthbPPIf
	 qSFNaCIjhLkHRpc9ea/VEFonoBuAanVsRcv4s+miAith74i8RiNeqPhBmadjo90wBf
	 mCqqOy0XZitNB3nAy4P+59bJpwcEfgy0IFYMPdqM81JYf+xJjo7CVt7Ukicd6DnWW7
	 BTOVwEWBLYiynQrDBSouLbzzu3A4VwzKdbv50VMT3ANirQ2XhMCH5zgZsACYxuj3hT
	 8SnTCb+RmOkKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E811080D02;
	Tue, 15 Dec 2026 01:20:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A5E6E25C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 01:20:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8B2CC60841
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 01:20:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yww9ovSQXYiY for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 01:20:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CB006605F4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1046"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1046; helo=mail-pj1-x1046.google.com;
 envelope-from=345ugawykd_acmfaqmyggydw.ugeaflwd-oajwv-dsfdaklk.gkmgkd.gjy@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=gAtpE1pv
Received: from mail-pj1-x1046.google.com (mail-pj1-x1046.google.com
 [IPv6:2607:f8b0:4864:20::1046])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CB006605F4
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 01:20:36 +0000 (UTC)
Received: by mail-pj1-x1046.google.com with SMTP id
 98e67ed59e1d1-3b9136bc02fso473469a91.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 17:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797297635; x=1797902435; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PV1hpcFR7F+PTaJ0gzzLArqTOjnTgVKTZ3rscXNlHD0=;
 b=gAtpE1pvVS5rfBa5SXXGQM8PDgOeeQET/64B7Nkm3wc5ZwVsq+LLNlfj2hbZkEGzOI
 f9clJmL3djqKavn2fuzViChRhzWvRVTP9jm7WQYubTgnR87AIkhAHDTSHClIgdMOl5Jf
 rbcGOXRNvy1tPJf02/YZv9Tf6eF5KvBRTQ8Lcnrd9qFwLxCb6/d8SvppDJHSeECRD1Ll
 8hDTT1/7ztYNru+2u5dJJytL0s+TCWVpSAsNDRsVC1eq+1978gPCA0YUAkXDSYe8h6gK
 LIzxBsS9Bpasv5GcxGRA6RfUhLZg+Hgh20lCaXYf1mjroPsnKlK5M8Uo2VrqCclKvqOp
 Gfdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797297635; x=1797902435;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PV1hpcFR7F+PTaJ0gzzLArqTOjnTgVKTZ3rscXNlHD0=;
 b=FqcuVlR7cr6TvkOXxeZ+1UY+nbSKmNyzgnL3eeToBl5mJyTvwSY3DyA3WhTrfnz7kK
 CVRZb0Oi1SOTYAumbuWCJj8VrsU997gCHdUDEXMH+1nO3L1ipiXx4o6nQVlzL/eqzz13
 4QkA9hxg2jPkVz32TFCsBl2BjI4lrMwAmJf++A2f5jEjG5Qdv8anhhxyVXTXtxBi57QD
 e6A4H0jUVCbRTBLd0Z31XvID20M+DjFB/CXA2Mbky3juC2rDGQ8XagNqVN8yu8fl9TFY
 pK70Qy8y6bf1mDABq1jxHeOVx2grkVlNLvYVFJkFsirf4uBf9YxJj1jIFHcVV6QcK7Zu
 KgWw==
X-Forwarded-Encrypted: i=1;
 AL+hErG7ioF707FFep3MvIPeJ+CfuxSTdN1ZNkYPih30Jyjw66LsD5EzcNN4uE/tJM3ZRq8xM1b1fxHC1zR5yqJ2KLc=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEhOj5vuf6TiGandVh6Ylyzkq1l/+RY3AlYlTq0yRfB864PkMQq
 XCYrmrHbCJhycTbP2x1QJLbCdWQV2i89WKWc1t0h9myW8N5cjpoiY/6ZDyqxMYCJfiuTF3y1/io
 JgiCprw==
X-Received: from pjm7.prod.google.com ([2002:a17:90b:2fc7:b0:3b4:2475:1d41])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1fc8:b0:3b0:9310:b255
 with SMTP id 98e67ed59e1d1-3b931d19ba0mr374577a91.36.1797297635371; Mon, 14
 Dec 2026 17:20:35 -0800 (PST)
Date: Tue, 15 Dec 2026 10:20:35 +0900
In-Reply-To: <898b2c2d-b1f9-415b-85c0-a9ceccad587c@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207090747.2862150-1-kuniyu@google.com>
 <95c1890b-51f1-435e-a373-e81c5d080f1f@intel.com>
 <axn9Y40ME6zUAApg@google.com> <898b2c2d-b1f9-415b-85c0-a9ceccad587c@intel.com>
Message-ID: <ayCVeKTe-SLm3B7A@google.com>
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 15:37:11 +0100, Alexander Lobakin wrote:
> From: Kuniyuki Iwashima <kuniyu@google.com>
> Date: Thu, 10 Dec 2026 10:24:55 +0900
> 
> > On Wed, 09 Dec 2026 17:38:43 +0100, Alexander Lobakin wrote:
> >> From: Kuniyuki Iwashima <kuniyu@google.com>
> >> Date: Mon,  7 Dec 2026 18:07:13 +0900
> 
> [...]
> 
> >> Does this particular issue (head page pinning) play sufficient role
> >> in the overall picture or this could be postponed for now?
> >>
> >> If it's critical, another quick fix would be to use napi_alloc_skb() +
> >> memcpy() in case of no XDP program, then you could recycle the header
> >> buffer right after building an skb and it wouldn't be anyhow related
> >> to it -- basically what your patch does, but without a separate array.
> >>
> > 
> > Yes, it is critical.  With 100k flows sharing 4 header slots (1024B
> > truesize each) per 4 KiB page in hdr_pp, a single stalled flow pins the
> > entire 4 KiB page and its IOVA, and header pages alone can still exhaust
> > the 32-bit IOVA window.
> 
> Ah I see. Since I almost don't work with sockets, I'm not deep into such
> issues, thanks for the explanation!
> 
> > 
> > Since this is urgent for us, I considered the quick fix too and picked
> > the coherent array first to keep header ring IOVA smaller and avoid
> > hdr_pp alloc/recycle.
> > 
> > Still, I'm happy to switch to napi_alloc_skb() + memcpy() + immediate
> > recycle in libeth (which also cuts skb head truesize from 1024B to
> > 512B and avoids duplicating the Rx path in idpf).
> 
> If this meets your perf requirements, doesn't regress the current
> numbers a lot (although I remember that at least some time ago, my
> colleagues noticed atomic contention on small PP fragments, so maybe
> small napi_alloc_skb() + memcpy() s would be even faster), this would be
> more optimal as a quick fix in idpf.

It worked without regression, so I'll switch to it in v4.


> Then we could investigate how we
> can properly move coherent arrays for headers to the generic layer and
> make it play with XDP!

Sounds good !


> 
> [...]
> 
> >> This also looks like any driver can suffer from this? Is there any way
> >> maybe to make this more generic?
> > 
> > Our internal NIC driver also migrated to page_pool around the same
> > time and hit the exact same issue under DMA-FQ IOMMU.
> > 
> > Patches 3-4 are already generic in page_pool.  Doing the unmap tracking
> > inside page_pool itself is tricky when pages are shared across multiple
> > descriptors via page_pool_alloc_frag(), unless we stop splitting pages
> > and inflate truesize.
> > 
> > I can move Patch 5's tracking/unmapping into libeth so both idpf and
> > ice share it.  Does that sound good for v4?
> 
> You can leave it in idpf,

Sure, will leave it there.


> I'll once again investigate a bit later how we
> could make this more generic -- if we can. Otherwise, I might move this
> to libeth later if/when we have such need or when I'll be doing another
> round of libeth improvements.

Sounds good too, thank you !

> 
> > 
> > Thanks !
> 
> Thanks,
> Olek
