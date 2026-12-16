Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B2F606A321
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 09:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=GWP07xiV;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NDiZD/gQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B03281F2F;
	Wed, 16 Dec 2026 09:42:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DWaLO3QijVXy; Wed, 16 Dec 2026 09:42:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D66B281FC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797414167;
	b=QjsEgn5HWBNehCSJJ545KH2FLJDQMDGPiaOiXQdLNpB5YA54y1GXabTtIXNO3VSJoGwk
	 B3lQNJBpsmO/bErn23q5z1uyq1cxusDgPenGHkL5LGyWfeqOTpmKLjIslnY5E2bL7IujP
	 GSUbpafQC6WK3Srd8oEK+9AgeFh6HJXUn5TZcmnwt75mx3eo/oz4RpAu1+teHulznkzna
	 HyAl1N5WbiMOrEFUMk/MaseiyDcCpZL9AmCusWdB9TOP1vYEqa4hVimlQyThv5cqG6t9+
	 acj9Ikyt6KHw5qX/8YA1JhYuWR6beE9X1f6SfE/7OWU17Vx/Ci6IbgloASpttnyoXmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797414167;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
	b=bY9MRpyWJV24g/R4gN7QPz9huiR14mkvjyqZbTlPrDmYfsxF8CS3GYHXtVqTk/9eEk/s
	 c8rGcdgoAsmGmlVEZcEDB4wckQZZ+6P5HnXFr/DMgYzhfZ+df1tuVzg+K1/dWq2GUlfKX
	 6pt8KyKDVfP81UQyXLOjV7HLiSmj67FELB4gMVuh56Y6AosP0y2cn9OglDGN18ROv1KJ5
	 cIpouGHxFX5XLBC40WRSpuHahxtV1QlhwaVpSYKiFUCV1Gp+sqjY1HR+glRIyH6r++1lW
	 iKOXsdUs3VDts0oDvcPB6USuUGZczp8UkIBwcXmO3qWc0qhtLtXD7yEDIiW/niN2aAQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797414167;
	bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GWP07xiVyTX/tdZBiGmUm+VnKOZeDLIgLCnOTHffgnKPDDhItjsm0rFch7+yXa2Cm
	 WIHGeQ7+utE0aZPdXFYP182qXw/gCuc/nltabaa9al/nKAzBNZvDsK0oiVZdoQP3hD
	 TLDkPm+GgHdMv2O8/q+je6rbW7TXerhB7Qq41pDKK9T7Es3LBMHz6SNuwPqnLbZ76a
	 9l6ZgOVddssfJra12w43gXa6dlRsmCXamU5GGV9Ev4BBygy0pEI6rrpzPJpi4AtgdV
	 lO6bUvkqo8KkZ7OOEaSMjZQLy6hTrL/hBY669oX2QFTbVNaNjs2dCL/nC8vP/YcFo/
	 ab0VMojjQKXsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D66B281FC2;
	Wed, 16 Dec 2026 09:42:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 49DDD372
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:42:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2F47140EE9
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:42:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id op1InxEhyw8w for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 09:42:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1379840EE8
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com;
 envelope-from=stani@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=NDiZD/gQ
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com
 [IPv6:2607:f8b0:4864:20::635])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1379840EE8
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:42:44 +0000 (UTC)
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f146d5607aso50225ad.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:42:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797414164; x=1798018964; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
 b=NDiZD/gQdtr4s37sz0wRmRveRkdPzhJYk/sI6KPbZWT8fgY/Y7M+++DQrqMqDnXF6S
 6Z/v+N+X8vQVIw37ewWtuaeNOY0EwsovWgpFPaS+S2H+HgVfxSw+LBXVs5hpqeVa0gvz
 zfWi+v9hmFYiKiYVa7/Qe5eoRKtVuXfXye4Z1NSLp0nn1atfJXwyT2Lzl4dK1Jv39Fi0
 KzXuynngE2XxzQHPKftfYwmSbUC51iG2hmWvDMpTk02ELtAPdXBcp7BIla6h1Zc/7B7h
 08NGQr7Q7JHqcjeGIhpTs3u+OYr+QhjXZXAG97J4feRAQPRRW10Ma/KLCjYfS3vTAxYA
 CUxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414164; x=1798018964;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
 b=e2R4kp1tb3Fr1/vy72JbpIAUQx60KEHe7V7uAe2liTT+cjWvf0sKw+gIAsBqTG12E+
 xJtmW9c/TJFU76TgUI+TkGU6vrUlW0nDgv1HBNthIBSbRtFtaqIvm5bdlxAswl+9i5g4
 2YcjsXxHyNodJJZakzTOYo5Q7VRee6v0rTgkbLxRtnalQhwY23QKeo4BqafCRpemauzx
 4lTksdjj/Zaz8gd1G2qY0GbGJW1faaN05KpBpo6NUbdakT4YUclPhGH+SepCttfiu2bq
 VXJpCR5iFkrcZR9jAeBOiYjMW7FKn9dAfDSoKaAZyS8bySIX8mcGVTabdsBbhWcE0lWE
 BwnQ==
X-Forwarded-Encrypted: i=1;
 AL+hErExcEZZPPs1+/TjWP0u9QGMxcxR4/kJ4MTwb1BK5nZeryPvxdObeKb0CryIvDc6IgoFNtYl29Mv68n26V2wErU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFKZRsxp+MhPlXdJtmFR1FwiFTZ5mOmNtkYhF3BfmSH5FKm2GBJ
 CWaYTOxfKhfLTKnnC0LfJDUeo7E7lmrW1aCpfOvjexT30fq0htOuahKwU8maWwQmP6iDXvrtC00
 GTuH8fNezrHguy53KQaB5u8ovOdXU8tXVfPnroHRT
X-Gm-Gg: AZFdTZfi/15ejR6zTIMJf1Yw6OEBz6oj7bQCK+R8NmTSV+SYW1m62vPl1uJ0MC+IC9M
 56JL7xIH+EYxREmBpQIxH6bD6XbVQIfovD2kZjg6MZl+pwdCR0PHUjVkUGGIqoiWI54hH9J+DCn
 HdF5KifLD9j2FL5et+hSVodPvjDOz1ljLkEN+5Kv6MQTNjUCSFVVfydSANEQHqVNKAhw+kEHBfS
 xnt5H9jlqoOpBz6BeHlORhLLHakjQnAV+OdEXJ5GuUnUkrHJX2xOjfXFLWuduiqLGfjJsEW4Un/
 4kD9X0B3OK3rG/z+7Gf/W4bzmFN2gY8YGCd1tXvLTCFTqOBpn0N+aV2xVZqLIvwBGl7YFOlGzQa
 7n3emH4N/FQzX7LyZ8QIYZd7rFqJEBD/WSO1NqC4GvrN/JSx1wAkHzzK3ddfv1esbsYy+zr/zfg
 M+Tix1l2iJXEc2+tx//A==
X-Received: by 2002:a17:903:3b8d:b0:2f1:b826:1fab with SMTP id
 d9443c01a7336-2f52068fccfmr2004985ad.20.1797414163395; Wed, 16 Dec 2026
 01:42:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com>
 <20261117145522.1910636-10-stani@google.com>
 <DMXTZHJA6OGI.3RFGSK5SE9RUF@gmail.com>
In-Reply-To: <DMXTZHJA6OGI.3RFGSK5SE9RUF@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:42:31 -0500
X-Gm-Features: Aa3M54qPEv6ZtbHmVtFcsgIzcI4JMPk3n0zo8xNnusTvU5Kb2sB2A4Fzw1YLNUg
Message-ID: <CAMGmCKfqeobmRBDcZQnpm3pTn-YmU=8BEkf-46sVYO+ThmD3VQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 09/15] idpf: psp: add support for psp key rotation
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Sridhar Samudrala <sridhar.samudrala@intel.com>, 
 Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Nov 17, 2026 at 5:15 PM EST, Daniel Zahka wrote:
>> + rx_gen->cp_gen = cp_gen;
>> + WRITE_ONCE(rx_gen->gen, psd->generation);
>
> WRITE_ONCE isn't paired here. I'm guessing the Rx code in series 2 will
> copy rx_gen->gen into the psp skb extension, but that would likely not
> be correct. The generation field in the extension should be copied from
> Rx completion metadata. If such a descriptor field doesn't exist, then
> the key_rotate() implementation might as well pin psd->generation = 0
> like mlx5 does.

I would rather not pin the generation though, because of how this device
rotates. The RX completion has no field for the device key, but the
packet has: the key phase bit of the SPI selects which of the two active
master keys decrypted it (the phase bit alternates on every rotation),
and the control plane returns the generation of the master key with
every RX key. So the driver tracks the PSP generation per key phase,
separating the two live device keys instead of stamping a single device
wide "current" value (unlike a completion descriptor field, a packet
still in the RX ring across two rotations when its phase is reused gets
the new phase generation, which fails closed for the old association).

What it buys over 0: on this device the control plane owns the master
keys. It rotates them on its own (the driver gets an event on the
mailbox task, which can't take psd->lock because the lock is held across
synchronous mailbox requests), and a function may not even be allowed to
request a rotation. The PSP core doesn't see these rotations, so with
generation 0 an association of a discarded device key keeps matching
packets of a new SPI with the same value. In v2 the driver advances its
7 bit PSP generation by 1 whenever the control plane's master key
generation advances (in both key_rotate() and rx_spi_alloc();
key_rotate() restores the driver's copy first so a failed rotation
doesn't advance it). For core-initiated rotations old associations stop
matching immediately; for CP-initiated ones they stop matching on the
first rx_spi_alloc() under the new device key, even on the -EAGAIN
attempt before a new key is handed out.

Thanks,
Stan
