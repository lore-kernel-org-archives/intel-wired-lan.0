Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818D5606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 23:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qyp8UndE;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TjnNYEll
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5829C812BC;
	Wed,  9 Dec 2026 23:13:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R40dhZWd9WFr; Wed,  9 Dec 2026 23:13:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D3DFB812E4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796858029;
	b=TU+7QDG0oehAem0QHt+Omz+ziEvfOLsJmWV9p1FnPrGW4HgxjCDRmCax6Q8FB56eO1ez
	 jpT/v7P18ONvQNY0dJ0ScdQp2ZdxMob8Tl7xMzpeBfaR7iycatoXmJiq6a+mQj+Mk8f0H
	 SdIyuljlPc6X73dWqek4WC4dE6wZUUpTuyxhLQZmmPP9DUafQP2tsN9TZbBrloboA/L0E
	 wAih4n5j8Iqrm1N47ebnUUaUmVY7bR9I4BSVZfUbMWrnN957D3l7h9uLEZxDGVC6JVtQg
	 CoIbtzPtuwJO+LS/NPHiTvWUKwjSnOKPhusVn6W2LUXKgl4pBXQNKVzi0lOCI9xAWYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796858029;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T9/ESefXaf4SAI8IKml4CBS07uIhcGRB6qgpz1xlxEM=;
	b=l/7zyty9zgRIMb0Kwrl7d2u7POfthlrmWqp5cQlNQ6y+Eh9Om0LTe3seg3i7X31IzqyW
	 zGw9lcpn4YR8z+dhOkEC5UvsvdVDBU9gfsRaRbEvyahLhPfprqzshuyou6XlV/avTxR1r
	 zEODPmOWb3+F8oc5O0m2UBIiiDdexP+7jRi1uQkImi6Zlx2Y1qOhQeqivmC6CN3RHKdE5
	 YpSIaUkxh7XZBK56J9xVpn5NXRRhIwYB2cSZXKBx/jDsSgL/CK7AKCuWxXTnrEysE6hkU
	 TV52S4OHVhEOg11ouYXLAihpLs6LijTIEXFLg9scKEXzNLdcTtaVwtwOI0s2R+wcWNw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796858029;
	bh=T9/ESefXaf4SAI8IKml4CBS07uIhcGRB6qgpz1xlxEM=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qyp8UndEa82/NSf0TD5Sh5Edic3RfgcKsqGuF1Tpe/pHoZmC9okWyPsq1IYxA6XOH
	 ksW/LQzl4MPfy5+c897vwr9GXyO5tmp7DbczW0WeAZLGDGhjIEsOVQ0e6Z2EkbFV2J
	 lkxcfc+2pIA+0zrfFS4DIsFSvD/Gtkl80HfmHowebTlMFva48IbrKigjQ1m32zI7OR
	 GlfyuSebhWgKC2gvN/ox0UdGgWA3HDzjMi5vDy6dBQnFQswQtZA2UKvf0ebJr4KbfB
	 +tvsoub2vA/TcZghXxsT5S1VMVGZdkIRyml/lrSabsceL0y81Ro61qmAypyGvAuyEG
	 C4M1ifnqx3AzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D3DFB812E4;
	Wed,  9 Dec 2026 23:13:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A766317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 23:13:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3BE9140B3C
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 23:13:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TNjYI3relx7L for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 23:13:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C01C40B36
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f45"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f45; helo=mail-qv1-xf45.google.com;
 envelope-from=3qoazawckdzejvyyrzotbbtyr.pbzvagry-jverq-ynayvfgf.bfhbfy.bet@flex--willemb.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=TjnNYEll
Received: from mail-qv1-xf45.google.com (mail-qv1-xf45.google.com
 [IPv6:2607:f8b0:4864:20::f45])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8C01C40B36
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 23:13:46 +0000 (UTC)
Received: by mail-qv1-xf45.google.com with SMTP id
 6a1803df08f44-921de759a01so29251426d6.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 15:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796858025; x=1797462825; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=T9/ESefXaf4SAI8IKml4CBS07uIhcGRB6qgpz1xlxEM=;
 b=TjnNYEllXa3Ujbyl6h2gkOQMvrYqqUPd9YQz57HoEqm9Ypf7GW63O4+cOp+V7X3/sB
 Wpl6ZgfCQiiP1Vb3EcM7eZN4vwUYXb1VevRAjBMHW0SA7VM37FolqnVhiN6d8WhgcosA
 F9+/wqVXBa9dY6pfD43G/NCOl6NuUiYRfdIkTvz/yLcqfwT127oVZ2s7VsYv4phtG6XI
 q8jLQyyC8MPvc1geKTMVeapcGn5ugPWlzpxXgPb+TZCm7ARCuLfLQ+km6AUgCRRsfbTQ
 tTZaW2d1ftwDt6PqslHxo9vKwNPw+/Sx1w9LCj4nSfADk/F40s/z408Q5/a2uzZJicr+
 hjTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796858025; x=1797462825;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T9/ESefXaf4SAI8IKml4CBS07uIhcGRB6qgpz1xlxEM=;
 b=UKLTjAl1tz5ZzazLUac0iVzlC7GGKqVDgyvhDsum1HuUeYIH7KfURSVMo3j6oo/iQz
 Z7m1xS4yCpGWufoBvZLX4pFzX7b/AjCAkjs0oiKtPOxb/MjAEwLGP4Wd7s6Z9QxoBc6I
 xeG/VYkmAbACd7N0h/FwpyyjxosWLlh465wk80eR75XNr+SXSk0HLacqaHP7/BDDqdS5
 OPHVoW7P0RX52VPiZ4T2gaESAXWSV2JzU0oG+7i1637Cs3bzyplEfb45qtsB9fCNVnTy
 s/uaRPuu6FTFPRfq9lRzkEunuisbY4hxS1Ka4KiqKkYVA8a58/XLbWrlZbVpJ2Aw97xG
 RlxA==
X-Forwarded-Encrypted: i=1;
 AL+hErFEyhMi8eMNpdZkUwB5SrARw30VKMgLPm2qKsCl97mFjVzRCsiHma35ylbl0aFuVcL9Fvx2upj3rlTSJUoHgqc=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFCvB21CRrXoPaui8a0bQxNn+ND9ETrSDgCGrprnrEY8o5lFhfx
 JLnDQ55LtC29uWQeRmjpPIBWsD0e/m/k3U8NnmqM9luNuzX4U6Y5VA/Su252ocI9Kq7+FMJ3Ira
 WbCM8b/Bk5Q==
X-Received: from qvqb4.prod.google.com ([2002:a0c:fb44:0:b0:921:d66a:57a8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:2625:b0:920:ee20:af2f
 with SMTP id 6a1803df08f44-923c361b590mr70190576d6.6.1796858024739; Wed, 09
 Dec 2026 15:13:44 -0800 (PST)
Date: Wed, 09 Dec 2026 18:13:44 -0500
In-Reply-To: <808db408-42a5-4f95-ba9d-7e58ebf570b8@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202211046.3007751-1-poros@redhat.com>
 <20261209101832.1108578-1-poros@redhat.com>
 <808db408-42a5-4f95-ba9d-7e58ebf570b8@intel.com>
Message-ID: <willemb.7a267629888f@google.com>
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
From: Willem de Bruijn <willemb@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Petr Oros <poros@redhat.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, 
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, 
 Alexander Nowlin <alexander.nowlin@intel.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, Ivan Vecera <ivecera@redhat.com>
Content-Type: text/plain; charset="utf-8"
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tony Nguyen wrote:
> 
> 
> On 12/9/2026 2:18 AM, Petr Oros wrote:
> > Hi Przemek, Tony,
> > 
> > this series is marked Awaiting Upstream in the netdev patchwork and so
> > is v7 of "ice: fix DFLT Rx rule handling for promisc and switchdev"
> > [1], so neither is in the netdev queue any more.
> > 
> > Arkadiusz reviewed v1 of this one and Alexander tested it on
> > intel-wired-lan, and v2 only extends a kernel-doc comment. Ivan
> > reviewed all four patches of [1].
> > 
> > Could one of you ack them so they can go to net directly? If you are

Why do these patches target net rather than the usual Intel process
through Tony's tree?

> > fine with a series, please add a "pw-bot: under-review" line to the
> > ack in its thread, I cannot move the series back myself.
> 
> Series LGTM. Not sure that I can change it but I'll give it a shot.
> 
> Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
> 
> Thanks,
> Tony
> 
> pw-bot: under-review
