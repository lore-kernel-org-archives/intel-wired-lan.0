Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0F2606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 03:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Tre9Xwta;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iTRsLMCh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3305A80F6C;
	Mon,  7 Dec 2026 03:16:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aYHSPSTFEAWc; Mon,  7 Dec 2026 03:16:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 45C8B80F70
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796613416;
	b=XFM2ZFVSh6xc8gk9V8/4kK2eQsJcd7xCoPxSVka9PLipGj2SaYbQCI/09AwCLupx4OYx
	 eqzePlu/vgkhatS2/UKQPYkZOnMWIkBHzXpqoiWn0LqwG6W5n1TLUY0MMxCq68s3qWVY0
	 VuWQtZ7PkPegnApo8Eczp2V09vOKzPkY8uF28v+k8cYXzl4yfSKdccR7hCz0hgeelobkX
	 1S5b01QmFRL+/CHUgxf99fnr38Q2ZkD+6jRvEuyOqb53ZtYjZviZYOB/JupiKSKLYga/d
	 lDWF8+m3FoCnfMLP+3S2DMrYAqAquGnRLYJ0kEVQaRUd/cHwSGGJqwbeh3BXt6yWD3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796613416;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=j1ig5bnoaO3FVW9vasvp2FAawLvK2+0KCpo+yIfXlXo=;
	b=mn2IiSXcYcYcucM5Hru7HvJt0akLK5L0LW6NVgkolcT7edGobOfM7dkVu3E/HJFPtran
	 vqeUkL38vmyHe2h47wzEIY/qGfwjv5K1HvVN1+XDXtjHHf5bRGQmUHkLJ31GPevO3m4lJ
	 SKKfZwVSpE1MKWD7p4UTt450JhMvaW7+fCvgR+VMrFIpvEVv+fkKMmJdzIyJxhRpdN8fS
	 JEC5zMtYMob9/ggJxSh8HDcjLxampTUumLl9j4gLhbO+cjZo2FY+VMBiPgwWkvsuxNk6d
	 Wyjjzj+YotVCaz2QSbjB/f9tvEaXv1aYLSlaQiOEn+GEEDYG27fZeIxOmE715rJ/mmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iTRsLMCh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796613416;
	bh=j1ig5bnoaO3FVW9vasvp2FAawLvK2+0KCpo+yIfXlXo=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Tre9XwtauxXDoIgH+sylAEsi9YNwC5C8CqtwyT5bomP9H8EApsnamTCu5E1KMaJtM
	 7WFVg/QyOaOvklCQJ4Uvxjk9saqxyBqw+9gayCZk8n5Ys3izREq4sZN3iXA1m/9G2c
	 dGnEBCXNMypFc62MLIDoTOTQ5uhNrGZz6kXdP/7kh8+puP8GEl7Pyy7WVb33j0mdRq
	 VvL/5aOC8nIaHxiTVt40I4Ote+/9jok9xisD6snmqH0pX2AnsNcu1BSpCfP64jCRwy
	 dT1MIoOgFkWQ9p7FdAQa8+6M6I+7LXspsnlbrr7qDhMGO+ZZuFRvkaGwNFBut0uCIi
	 Ulj8yY/ePjczQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 45C8B80F70;
	Mon,  7 Dec 2026 03:16:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3750C1C6
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 03:16:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 28D4780F70
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 03:16:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VC8XTebTjyyF for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 03:16:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4195B80BE2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::645"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com;
 envelope-from=3jcuwawykdycnxqlbxjrrjoh.frplqwho-zluhg-odqolvwv.rvxrvo.ruj@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=iTRsLMCh
Received: from mail-pl1-x645.google.com (mail-pl1-x645.google.com
 [IPv6:2607:f8b0:4864:20::645])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4195B80BE2
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 03:16:52 +0000 (UTC)
Received: by mail-pl1-x645.google.com with SMTP id
 d9443c01a7336-2f05b674e3eso28001745ad.0
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 19:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796613412; x=1797218212; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=j1ig5bnoaO3FVW9vasvp2FAawLvK2+0KCpo+yIfXlXo=;
 b=iTRsLMChW0mVlaJ89A3YUtF+ZXbuXJIb55Nnj9JZCZTjIhunAS2bpYsBnt8d9X/jmp
 enISptzA4K1Bc53uPlSQWyaI/ZTt89y3v3Ib85XtL6BmdDK+xKTIG49DuMNrKkRmdu5z
 3ShJnurjlJwRJyXp1y+Cb0d5GPzb5r4glNwKP1Fize8dZEYmXluLDU2+L8PO4ijhkTGz
 6SzIH0EPSPWpO4wGL8I+oy7cbdYJ7lDzsMRsx3v3dmPSncSiYFuZ1lij9QPOWUpZPZI1
 55PwlFD+L0lzzeLMiWJCgaR1VerTay/GLvtBym4Hpb6wIWRIAMe5mAvpmLTzlUllQUZq
 oTkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796613412; x=1797218212;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j1ig5bnoaO3FVW9vasvp2FAawLvK2+0KCpo+yIfXlXo=;
 b=lSutR6oZY1qqhxsG2BDAh+pAuxHA4MdkEcwzzAODj6UmU/EQPjPZdf8Ofd+sNfV43A
 PVeSwksOeBkzzq00xKlp4n0dWbOyPKLZzEXwSHshHbMlItqLAeBfzegIoCKNrOBsMJRF
 eCZLi5/7aZ54m3xv4kIVtUjoKBD7czcN14/zzv9Gwx38PdlPl0wP5KPyrSR8HcvCDabT
 wLVF41naPus5vrEGJStcqP0iT5CLJ8qr1QJ2tG48CwOto2ZxSD6BRtCK+l4MZ3XtWVzj
 SJQY7QPknAtymDKVaJUqXpe14ol+hOoay3e1KZAI7lVcpfHh+oHkkomVhZAPZmWidMWX
 wZoQ==
X-Gm-Message-State: AB4q+uFrsGyefBOvYk65r4EFwydbZuUDyF4fIIFCYLT/j9YQ0zfr66JA
 1JATbEXSVK09gtL3R5xEfgLDENQTRxkCxg/CxH90AC9KplnKONcL/XCBnQb+Zggwqny3GjevHRq
 4nm57ig==
X-Received: from plcq14.prod.google.com ([2002:a17:902:e30e:b0:2f0:3bd4:1112])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:1109:b0:2e5:c563:c0dc
 with SMTP id d9443c01a7336-2f1ba1ca3bcmr108912635ad.42.1796613412131; Sun, 06
 Dec 2026 19:16:52 -0800 (PST)
Date: Mon, 7 Dec 2026 12:16:51 +0900
In-Reply-To: <sashiko-outbox-251555@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205125237.2290932-1-kuniyu@google.com>
 <20261205125237.2290932-5-kuniyu@google.com>
 <sashiko-outbox-251555@kernel.org>
Message-ID: <axYk6E8WkvWLbSh4@google.com>
Subject: Re: [PATCH v2 iwl-next 4/5] page_pool: Allow drivers to unmap DMA
 before returning pages.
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
	SPF_HELO_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 13:15:48 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] page_pool: unordered dma_unmap_cnt increment risks UAF on
>   pool destroy
> - [Medium] page_pool: dma_unmap_cnt shares cacheline on 128B/256B SMP
>   architectures
> --
>=20
> commit 478e1772cca7ebcaee62ee863cf1ca0ac47a1dc8
> Author: Kuniyuki Iwashima <kuniyu@google.com>
>=20
> page_pool: Allow drivers to unmap DMA before returning pages.
>=20
> This commit adds opt-in early DMA unmapping to page_pool so drivers can
> track active DMA mappings and unmap in-flight pages before they are
> returned to the pool.
>=20
> > diff --git a/include/net/page_pool/types.h b/include/net/page_pool/type=
s.h
> > index 5306e34105eb6..89bde9df0872c 100644
> > --- a/include/net/page_pool/types.h
> > +++ b/include/net/page_pool/types.h
>=20
> [ ... ]
>=20
> > @@ -261,6 +263,9 @@ struct page_pool {
> >  		ktime_t detach_time;
> >  		u32 id;
> >  	} user;
> > +
> > +	/* Separated from pages_state_release_cnt by slow/user fields */
> > +	atomic_t dma_unmap_cnt;
> >  };
>=20
> [Severity: Medium]
> Can dma_unmap_cnt still share a cacheline with pages_state_release_cnt on
> architectures with 128-byte or 256-byte cachelines?
>=20
> struct ptr_ring is SMP_CACHE_BYTES-aligned, so mp_priv begins at cachelin=
e
> offset 0.  On 64-bit kernels, pages_state_release_cnt sits at +40 (+32
> without CONFIG_PAGE_POOL_STATS) and dma_unmap_cnt sits at +120 (+112), so
> both share a cacheline on powerpc64 (128B) and s390 (256B).
>=20
> When early DMA unmapping is active, the NAPI CPU updates dma_unmap_cnt in
> page_pool_dma_unmap_netmem() while remote CPUs freeing skbs update
> pages_state_release_cnt in page_pool_return_netmem(), causing cross-CPU
> false sharing.
>=20
> Marking dma_unmap_cnt with ____cacheline_aligned_in_smp would guarantee
> separation across all SMP_CACHE_BYTES values.

Will add ____cacheline_aligned_in_smp.


>=20
> [ ... ]
>=20
> > diff --git a/net/core/page_pool.c b/net/core/page_pool.c
> > index d7c88c0b67e53..cf2afa2952827 100644
> > --- a/net/core/page_pool.c
> > +++ b/net/core/page_pool.c
>=20
> [ ... ]
>=20
> > @@ -752,7 +755,23 @@ static __always_inline void __page_pool_release_ne=
tmem_dma(struct page_pool *poo
> >  	if (!pool->dma_map)
> >  		return;
> > =20
> > -	__page_pool_unmap_netmem_dma(pool, netmem);
> > +	if (static_branch_unlikely(&page_pool_dma_early_unmap) &&
> > +	    pool->dma_unmap) {
> > +		/* Pair with page_pool_dma_unmap_netmem() / releasing CPU
> > +		 * before reading pp_magic in netmem_get_dma_index().
> > +		 */
> > +		smp_acquire__after_ctrl_dep();
> > +
> > +		if (PP_DMA_INDEX_BITS && !netmem_get_dma_index(netmem))
> > +			return;
> > +
> > +		__page_pool_unmap_netmem_dma(pool, netmem);
> > +
> > +		atomic_inc(&pool->dma_unmap_cnt);
> > +	} else {
> > +		__page_pool_unmap_netmem_dma(pool, netmem);
> > +	}
> > +
> >  	page_pool_set_dma_addr_netmem(netmem, 0);
> >  	if (likely(PP_DMA_INDEX_BITS))
> >  		netmem_set_dma_index(netmem, 0);
>=20
> [Severity: Medium]
> Can this unordered atomic_inc(&pool->dma_unmap_cnt) write to freed memory
> when the last page is returned concurrently with pool teardown?

I'll use atomic_inc_return_release() with
smp_acquire__after_ctrl_dep() in page_pool_release() in v3.


>=20
> In page_pool_return_netmem(), __page_pool_release_netmem_dma() increments
> dma_unmap_cnt after xa_cmpxchg() unlocks xa_lock, and the caller then
> updates pages_state_release_cnt with atomic_inc_return_relaxed().  Both
> atomics are unordered and sit on separate cachelines.
>=20
> CPU0 (last page return)           CPU1 (teardown)
> page_pool_return_netmem()
>   __page_pool_release_netmem_dma()
>     atomic_inc(&pool->dma_unmap_cnt)
>       (delayed / reordered)
>   atomic_inc_return_relaxed(
>       &pool->pages_state_release_cnt)
>                                   page_pool_release()
>                                     page_pool_inflight()
>                                       atomic_read(&pages_state_release_cn=
t)
>                                       /* sees inflight =3D=3D 0 */
>                                     __page_pool_destroy(pool)
>                                       kfree(pool)
>     dma_unmap_cnt write commits
>       <-- use-after-free
>=20
> On weakly ordered architectures such as arm64, the pages_state_release_cn=
t
> increment can become visible before atomic_inc(&pool->dma_unmap_cnt)
> completes.
>=20
> Because page_pool_enable_dma_unmap() requires !dma_dev_need_sync(),
> page_pool_scrub() skips synchronize_net().  When another pool still has
> dma_unmap enabled, static_branch_dec() takes the lockless fast path,
> leaving nothing to order the write before kfree(pool).
>=20
> Using release ordering on pages_state_release_cnt (such as
> atomic_inc_return_release()) paired with acquire ordering when
> page_pool_release() observes inflight =3D=3D 0 would close this race.
>=20
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205125237.22=
90932-1-kuniyu@google.com?part=3D4
