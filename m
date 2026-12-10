Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F9B606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 01:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wQMKMvp0;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZDmlR9t/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CED0383C4E;
	Thu, 10 Dec 2026 01:05:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X03_qYUGuT1u; Thu, 10 Dec 2026 01:05:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1304983C40
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796864758;
	b=sxlC8cek3B7keuCIcSCxchJPV7xEshj9NG5t0f+kqgOWBjE2xv9b5ifZSWVDdS2nPkUg
	 O71uLp5jFQSmsoO4An5DjVRKmUbOjN8J44NdTQF4R3plz8Vs5PddahSpHP9C65Y0CajxL
	 vjaFU4PRPBtx8Rs5/JBwmNqmfwCMC3CFViAMPbdXo0ST9Ihf8+kbICMEy/AnYrcgstZaH
	 n8W3c814oioP+8+uMdjlLcC/kULEQ4sJQ13XpErMmNJIwytoJJeFzNx49tsXrGn7u56pC
	 H0MIA+pKa8xyslA3nVrUh962HOAAXYFmSjn3SgKLoCGSrNaDFjALyvoYC6Hvx+6VMCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796864758;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=h2z4NeDKTu7uAvrf4K33QXZilv8gPjq1hKxxLz+PqI8=;
	b=mW3aW3i+aWtY1geKsS6MK3/srAthP2M2t0Sk7XlmLJhXPVOM5aCtK4W4Vdno6ufgFvNu
	 mU36JR9Tjsf5Ea4gzsoW+fT9TJPGEVxqVpiyXBuHRIKIqNa4n+TvmIH22KKCznDcpr1DG
	 H705LjYeKMu2eKJFWRt/1Lidl3qZiiBKdVQqaePiEQ0TSbSrh3zavAOvCgNfLLqFr13wV
	 iVUSupvtHmj9UUHlrOBFVlojr6LN5VE2OA2l8I+SqjluXqvHzDsKke4FdpZpm6/OZaqSk
	 VWy7PCow4kKfR+TKkWFZ/IppGkgNNkIWIo6mBKb+1uNnmubmGqc+lCAaeDYoRndSiDg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796864758;
	bh=h2z4NeDKTu7uAvrf4K33QXZilv8gPjq1hKxxLz+PqI8=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wQMKMvp00F2pz/yGKrvozRvP/RaD13xNkaypwiMgqPaVsYH339fGiNpYw+PqZQZaB
	 YeSwbmvbQiQTpnqTMw3VciCmUCvLL3J9Kve6x3xRUW5vtSSovNo6jw8IjmX4yWSiPp
	 McOL9ZohX708v6vMRPF3nTRaMsHUbNidad1B666tInhxI4ZH9EUjtRHR3LDkQQbuP4
	 LnJRXEo45HWeABAy448Fyp85v1GGJlR20L+hrUJ3vzdVhAxdsHKuB6l+xFX/mizc+X
	 wwHflLRaRV6vywxPlGmOquHQA+Z71x/l9L47CMSezAtlE0UfSxAg0t+Kve8xhIgr2g
	 HB6jbK3F5g+yQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1304983C40;
	Thu, 10 Dec 2026 01:05:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C11C325E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:05:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B2455400F3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:05:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EUG-Sx1_NJ_a for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 01:05:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0CB88400B4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::447"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::447; helo=mail-pf1-x447.google.com;
 envelope-from=38vozawykd68zjcxnjvddvat.rdbxcita-lxgts-apcaxhih.dhjdha.dgv@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=ZDmlR9t/
Received: from mail-pf1-x447.google.com (mail-pf1-x447.google.com
 [IPv6:2607:f8b0:4864:20::447])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0CB88400B4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:05:55 +0000 (UTC)
Received: by mail-pf1-x447.google.com with SMTP id
 d2e1a72fcca58-8e2f375c58cso1227766b3a.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 17:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796864755; x=1797469555; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=h2z4NeDKTu7uAvrf4K33QXZilv8gPjq1hKxxLz+PqI8=;
 b=ZDmlR9t/A1MSXA8zfmq3KGB04mpA7qFHdthorgAfPQ+Qlxt9PhjywtzaMCKJTgtSPj
 FcfVjmTL1skoQH34+t5Pw2zsahm1AWa1vEWPEI4yD8r052Blktbj7Lvv86IT13ZxGMLw
 01ATVvGTCQGNYy9XqCi9fgePLLUsSDkhyxKWEjj52F7OoEnfcC+pBA3QTh7aN11LyUQr
 7kCGLX7b908DYWAsAFjCPW7dneCUqo/lC1BFgYdsthCQWgCObk4y5+y4QbV2t0ME5Cdb
 +MQfPoEq4jNNpW3mpjrPlUmtqmMu1sMa1w1gVH+pZsS9Yr1VVnT9PUpUOhae/IyWNni+
 0HlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796864755; x=1797469555;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h2z4NeDKTu7uAvrf4K33QXZilv8gPjq1hKxxLz+PqI8=;
 b=Jjk25IZp9LTuDUERrGHHb/rzaUdcodclw8UsBH+E2DZAaYT10Q0FGkmxJ5mgZRAzdq
 TogKv1LaazdtBH4HW4M7jIKV39xMrVJHTqTXAYO6/peQ9pYxe9FXMwpIK6kcGmFaELKS
 JuQGvGeVGHbP6JoXZJ7TlDDp9IBfA4k9lgY/0BSge+lc0okq9+DNXCxMU44Pw4Qx7qXX
 knGBGLxNd3JueFBdXKenaYJfGrA1uAo3KatmPZTQypwVuDwy9+ADSYVUI7zVZx6XtS89
 62p7poxJYVdaUsd1Djju7kFDBW3+XO61JqOgHiOVQ/70xXZqTQ9WtjUs4BG2A1O4/Dpl
 CNSg==
X-Forwarded-Encrypted: i=1;
 AL+hErGTKet0xHNTR1t/UH5xyrJPyLvGJszptbv7h4ZRCC43ZFXuzL3Sb/03uHTIRfI8XY6LnBJNGzoaGn3qP4VHsDo=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFKtplELO1Yf0B7RHZPnnXVinsqQuriFzQQGMS0hWZaK6ywxuBO
 a0GsPEOZOM8+BRn9eeWKH8Koa0XVIBXdkBY0MzbWwIKmg7nP9sdR7EACnojNSn0wWSoFhtHXr7r
 CfL712g==
X-Received: from pfaq12.prod.google.com ([2002:a05:6a00:a88c:b0:8e0:5884:671d])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:438a:b0:874:705d:f63e
 with SMTP id d2e1a72fcca58-8e4f9a7fbf7mr4209219b3a.32.1796864754811; Wed, 09
 Dec 2026 17:05:54 -0800 (PST)
Date: Thu, 10 Dec 2026 10:05:54 +0900
In-Reply-To: <4dfc3063-fd0d-452c-903c-7bc15ff62d61@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207025251.1774574-1-kuniyu@google.com>
 <20261207025251.1774574-2-kuniyu@google.com>
 <4dfc3063-fd0d-452c-903c-7bc15ff62d61@intel.com>
Message-ID: <axn3mcefj1FwWgin@google.com>
Subject: Re: [PATCH v2 iwl-net 1/2] idpf: Avoid double recycle on empty packet
 in idpf_rx_hsplit_wa().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Madhu Chittim <madhu.chittim@intel.com>, 
 Phani Burra <phani.r.burra@intel.com>,
 Sridhar Samudrala <sridhar.samudrala@intel.com>, 
 Brian Vazquez <brianvv@google.com>, David Decotigny <decot@google.com>,
 Li Li <boolli@google.com>, 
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 16:53:41 +0100, Alexander Lobakin wrote:
> From: Kuniyuki Iwashima <kuniyu@google.com>
> Date: Mon,  7 Dec 2026 11:52:37 +0900
> 
> > When header split fails to separate the header (!hdr_len) and pkt_len
> > is 0, idpf_rx_splitq_clean() calls idpf_rx_hsplit_wa() with pkt_len == 0.
> 
> But if both hdr_len and pkt_len are zero, then the HW wrote nothing to
> the buffers? Is this possible?

I haven't seen it on real HW, but Sashiko flagged this double
recycle while I was working on another IOVA series.

In fact, libeth_rx_sync_for_cpu() mentions and handles the
len == 0 case explicitly, and idpf_rx_hsplit_wa() also checks
!libeth_rx_sync_for_cpu(buf, copy), which can only return false
when pkt_len == 0.

If that branch is ever taken, buf->netmem is already recycled there
and then recycled a second time at the payload label.


> 
> > 
> > idpf_rx_hsplit_wa() invokes libeth_rx_sync_for_cpu(buf, 0), which
> > immediately recycles the payload netmem.  Execution then continues
> > to the payload label, where libeth_xdp_process_buff(xdp, rx_buf, 0)
> > calls libeth_rx_sync_for_cpu() and recycles the same netmem a
> > second time.
> > 
> > Let's skip the header buffer overflow path when pkt_len is 0
> > so empty descriptors are handled once by libeth_xdp_process_buff().
> > 
> > Fixes: 90912f9f4f2d ("idpf: convert header split mode to libeth + napi_build_skb()")
> > Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> > ---
> > v2: Avoid incrementing hsplit_buf_ovf when pkt_len is 0
> > ---
> >  drivers/net/ethernet/intel/idpf/idpf_txrx.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > index e3a68b4e97d5..615e342a207e 100644
> > --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > @@ -3698,7 +3698,7 @@ static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
> >  
> >  		hdr = &rx_bufq->hdr_buf[buf_id];
> >  
> > -		if (unlikely(!hdr_len && !xdp->data)) {
> > +		if (unlikely(!hdr_len && pkt_len && !xdp->data)) {
> 
> I think it's better to put the new check to the end.
> !pkt_len here is way more rare than xdp->data, by putting pkt_len to the
> middle you add this check for each non-head fragment. If pkt_len is the
> last one, it will be checked only if the workaround is needed.

Makes sense.

Let me know if you'd like v3 or if you prefer dropping this patch
in case HW can never produce !hdr_len && !pkt_len.

Thanks!


> >  			hdr_len = idpf_rx_hsplit_wa(hdr, rx_buf, pkt_len);
> >  			/* If failed, drop both buffers by setting len to 0 */
> >  			pkt_len -= hdr_len ? : pkt_len;
> 
> Thanks,
> Olek
