Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B561D606B504
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 18:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9m489i5r;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UOqOTDGl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 94B7940BB9;
	Fri, 11 Dec 2026 18:22:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2b1qjFgJ-SiH; Fri, 11 Dec 2026 18:22:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 073C240BBA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797013378;
	b=bFQb87GMY2O58l2GCtTGoEASqaRPoiTamLKzpQGo+85/dzYCSK/v2iF6Ay8HB/z8x8zI
	 Fi5OUvbrioz0pVPx3GzN6tV9kTl7nDdaXjI1BO8aMrU909o9UaCr6t+U+r+JkkidpQrcY
	 GBNGf7aJI4OArXIwU5YBvsMGsfuMKa/nl7lMVDtIQGw1tTtZMbDFSXh+Wn9hFWe79HSdE
	 EU6aLjuJBWeB/g9xNkbzfmglD3mtulrfuAolgk0xaPBMJhdb8ICSCVoCuFFYmRIsTlzkb
	 JOtNnoXLA8az+Z95GK2Fv4CI2WNVblxVZy793UCFyVEoYxSD1DmxyBoGqoOuiOi9FHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797013378;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
	b=W/w5WbFA3aOlUR6PxHcezWJx+I7pUVX/4RGhZDoFXfA97X27rNJ9pxwerpN1NhgAaYsJ
	 6xzWppASacLZU1h5thI5nzqjUBEFt9R5BTl4RDdbDbw4X7M3LXkCJhBTrcUoCXCYuEMjk
	 2RhgoDqrAhOtUlXBl4cKJ5eOhcOP7GEPoxUax4vvtNIew0Cq/ZyoAxyFMSk9rwClePzAX
	 kPHTYRNs7HyZG+xCCbIDj5/NJRn+DjcMW/quK8rD38L4n7CDXiqr5S16ZS1zOTWOyW0Cp
	 yqXgiqiSzViDuBUgMz3l1/bxbvlIFaTWJbS61Jam60L4PXjwmF1pzC3UTZIPibN8h4w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797013378;
	bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9m489i5r+2V8ZfaRI2Pl/5Pi+50ob9gw0Blm05QJSoHD2J3vwCMQ5WkMPhSEN0fdm
	 dAQxnjJFpnik3ku5eJa4xej5drjz6lYUpu+iwkcop3BmresUPw9M4hOo9KEspDzVCD
	 npd4Za9DgA/f/adWEr8dcVlmMXDZARzvmB85i/rwcR1Lc2fccr5kmDsA8ibmDli8QW
	 2Mrw8Potc3AegZ65eOgX69goRfhLPsa3SSrXtyxKFqdc0sS1SlDwZfY4+ODyiBD/hU
	 eqfLxSqBHfYxKJ/kKVQZ2fPFqtlfTAxL6T4bclzN7XvOaAEO2+17mXt8+k13EHwztF
	 zcO7wOfUJ5Ltw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 073C240BBA;
	Fri, 11 Dec 2026 18:22:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CC20D1BF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:22:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BC6D181296
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:22:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3G6ZnOzoJAXI for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 18:22:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0456881292
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::e36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::e36; helo=mail-vs1-xe36.google.com;
 envelope-from=brianvv@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=UOqOTDGl
Received: from mail-vs1-xe36.google.com (mail-vs1-xe36.google.com
 [IPv6:2607:f8b0:4864:20::e36])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0456881292
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:22:55 +0000 (UTC)
Received: by mail-vs1-xe36.google.com with SMTP id
 ada2fe7eead31-7cc3eb09dd2so467076137.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 10:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797013374; x=1797618174; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
 b=UOqOTDGlEk/f8RCvUM+ObhZm/xVEopG3HFzW1dbJUhv4Q/wM4JV0Gh1p/6WfovzNQ+
 mpUVRhT7FFXInvaioT9auMG2esks5QNrGGEYKJTaOuOe+/r3Apkcklp+Alxlkg0b7unz
 4wWoPlnGKIbukLe3csSY4fUBbFZuWKhzjxeGk2sOyOau/Mjag6mQ2ZPOqymXFB5OcVOe
 nEAumsXfAD3UT8egSk0mCypIXFYuvAOMaMhkYVDC/uHrazdiw+Ri1jOQX5+B5LVfII4y
 pzaTSageTose8sqVka/zlWxLOwnIfeFAZ+2Ll4YuBR0yN9yjvIGvcmiTiNXSrWZGnRtC
 P8ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013374; x=1797618174;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
 b=ze6hRSoQ7tprX3Pw+Ch04Jt1rJ2OIjybLwV28n/nybfgEsr4gUrEjS0Z+okO0YF4lG
 mPJuchwKrnV5XrL763GeOm+7cxfn82edxkRnr9JbAu4nw6GQIOKhgH4PMXTasnObSpkL
 Wh7LJMZP7ucz1hvvYKutk6AHlTAhBhONXnkVGmFStZ6PU3Jx9XRlK0SC1HsNal4spBXm
 QHZLWFTu4YibRveTEMb/NDbNCELwOUC/L8040SYZHfbqi70sYLjuLBhTmXZRCUa1rtX+
 3Q+0IAYZ1vWBLADAb2tTXG9ijDrzAY1mb9gY0KvrGGAN4SkqYvNAU6metTQzoQfHBYyA
 s0Zw==
X-Forwarded-Encrypted: i=1;
 AL+hErFQ0tGxXIw6/LIJbWy2/92LTayv1xS0LQPAD7beCmnwusTpWjnj/hYnIShKhUxLMCElLr+jV/GpkVB7LifoqqA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGjgWrP7fQx4IICHNBEFYebeDq6UldogXrWTyLEDEQ4Sf1MvytF
 ODbTHQEp5R6KOFFU+46HnkJMSudHP9m71dDtAny9/ZsUav2S/iBjmJoUbuq/ILnRg2sCNnlWLXN
 D3gmofAkeksba8l9Av5T/VLW/9gWbkPNybdUL1wzV
X-Gm-Gg: AZFdTZeXlakeKlbg6b0omzQE+rG2JU5Z/wclXsCFrsfpSY4C7zdhDtkia8RUd46aL+W
 nTtUEvLaolAajEKW7nscYyBdIQr3CIdyewLHaeb9/9DeICriBFXTKC6k6owA+toIT59gPqdbPRi
 Wmk9xE+MmzfxP7JyZVac7MwJp6WUe6ilWC2z9iDj+DXWEY1bho1zQOOHnJBlt9fj2wo/J76p8Hs
 5sYi24XBNcKJP+GavNMhE4zq3Eq1/vsOTTu8KuB04pbHcfoDRJ9kdidKztChwcYNb6W9CBMAV46
 QIF1RONx5zZ23psJx6hrBABVnAoG3cslIzt6B86qtM724hLjMAHgNCtG3AGu9sw9hE7VzZmdLYr
 HHk9v0nka7+4Anr4RLzyRB1I0OIlQvJOW40745/NthTS1eIqvzEpcaM7h1CcCo0qxZxlPh9NdpL
 z40xg=
X-Received: by 2002:a05:6102:951:b0:7d2:7dcd:7c99 with SMTP id
 ada2fe7eead31-7db73067cd9mr3222212137.7.1797013373724; Fri, 11 Dec 2026
 10:22:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209164955.540174-1-brianvv@google.com>
 <179683520995.3307.16552705368429260373@kernel.org>
In-Reply-To: <179683520995.3307.16552705368429260373@kernel.org>
From: Brian Vazquez <brianvv@google.com>
Date: Fri, 11 Dec 2026 13:22:42 -0500
X-Gm-Features: Aa3M54qcwMDzULBf-U-3BpxS7NXtRswT9SBsb8U6erK2oszXrSUNeVJF8b6j0m0
Message-ID: <CAMzD94SLkPw=f4MiK-bL1B_36Vu7UxSmDm7kBhju4FJD+JOL4A@mail.gmail.com>
Subject: Re: [PATCH iwl-net] idpf: add read memory barrier when checking Tx
 completion descriptor
To: netdev-bot+sinfo@kernel.org
Cc: Brian Vazquez <brianvv.kernel@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>,
 Pavan Kumar Linga <pavan.kumar.linga@intel.com>, 
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 Madhu Chittim <madhu.chittim@intel.com>, Joshua Hay <joshua.a.hay@intel.com>, 
 linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>,
 Li Li <boolli@google.com>, Emil Tantilov <emil.s.tantilov@intel.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 11:53=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
Manual inspection while debugging an orthogonal issue.

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>

Hard to reproduce, but definitely possible on weakly-ordered platforms.

>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>

Built and booted on IPU E2100 (8086:1452)

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
