Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF2F606A329
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 09:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Yi/421IA;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bcm6JBdR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19A098206E;
	Wed, 16 Dec 2026 09:40:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F8DdP3h4ywEf; Wed, 16 Dec 2026 09:40:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 448338205F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797414003;
	b=U8hT/P1yJhR9xWZn9U68zIRK1fzhdMr/FjAzW0+k/KkB5xR3E/JrjpGCGEQMwTah5n2M
	 aIa47s8K1DH1RDRmP3qipE+2QaojR3CakWvTbnqL3IuxMK4o2w1jeFtcisJaeAxd6GEwU
	 be9IPVZExZXXIhmOxTlUAmsO5XeqIhBa0HVsv+hlgfhsSGx6tlBlxLsrp0kL/0bnXijga
	 npouyFX/b9lzYLsaM539SQq2Nw9exCc0paqhqVipZXwiw5lUL0yPLg1Wh39J827c0BpEC
	 Wp3HEvXI8AZP+5xXlyL7A4vrWza59lNLzhgdyGQCWcQQOAfuGgHWGT08vk6leAX/CNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797414003;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
	b=VsRdvlLf9p8nTHaiiJjx4hpj6WTcyn9ZcQdpJkc8NgRtXdDdyCNpsXbSf1AO3L1kIFmq
	 9aAocgkgu0+XnRw16Zw4TDqOfbsEHTGMj0TPoiIqr34LUOx6r7mWzJ5MqJHY9YkBpsjrb
	 8gedBZGXlBl7Sp8ZryEt/dPBdEkbKYfAOBGWArXXmQmSeNI7HbbP483YT1VA4YabyDYcV
	 qFC0eRqNIq1/QESHgVS3hJVaVDUI38QBGXfTQCM04dcpNghjK9LOdQovSQmuff0VJN3mX
	 VMnv7LnSwnhvVxStwNDAVR/auz5RV7GuG5LZ20zghdEUSyjuF1rB2QWaOvvsN1WdNWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797414003;
	bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Yi/421IAY/AaYyoIx6XQoUlcW5ZBajc3hSNDUvp1ujuigUmLl1avA11r1vkfAAQR7
	 y2EKE/ekDkB89ip4sCDARZyeTV+dHNfcXtF4JpvNI33nTh94cchhNPfv6OxKevyP3y
	 ElkHqnZmi0GE5TisJIaljhQy4PJtVyxzlktyy34nb5N+y94VsflAITerxxcENNSj/y
	 RbEWX4s7qyk+C9Yiitr83Qc5ZBVUY9vQWpSCYnPtnE3diS1OoGvEt1tBfkCgr6m+Et
	 3Txv94oT+gI0pTGGDVtJBbm1pOKoLDfI/MokDouGigxK4YRi9NxIJN+PY2daML51Pu
	 PmaZWAYjo92ZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 448338205F;
	Wed, 16 Dec 2026 09:40:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 498C8372
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:40:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2FD7560DE0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:40:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0gOUWeWRXvHH for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 09:40:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 878DA60AEA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com;
 envelope-from=stani@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=Bcm6JBdR
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com
 [IPv6:2607:f8b0:4864:20::62e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 878DA60AEA
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:40:00 +0000 (UTC)
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f0e8bbc7a4so47015ad.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797413999; x=1798018799; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
 b=Bcm6JBdRRzs5H/zfjqe7MIGOoVeqiSVkyR2e91JZYqWl8OXZRYjW1Of5FejbHQ7G9b
 T1Lux8+qQDL88Iassp/Svm5aTGRyQ7HvRFiAeKLODfqHCziA5i7XsuivLlZs9jHIZhlE
 YTW7kwi9i/IjgjtZlS9J3zJo7y6nBXNv4J6U3wdKJkAo9dRGAJVNvtR7eT+jaiL6qEOb
 QFRV2ICc8NWl6zYdgpIvr/tfP8P/4q2FEc4R1/grGL6Tm1nMEpGk6yn4lYJIBiO20cr0
 gvRW85LwdF+HjNxG/HdQSr7p3920Qjh4+ejegNBR+5jbDXHoE3kIDp7uYRXl3ZKZ+heG
 xhCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797413999; x=1798018799;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
 b=CyyUpakXkzIBw8dN6X6PYRsR+ItcCSp+9SYpk1yt0xr9on9rg77DGHLP+NIZp+OJIe
 J80rK62eS6BGkgnu+xK8gh2jpj8jt/IMsjdEOpm/Q7PhNkFKcDC8SsnWnyDdIbbJWTnq
 Y5HmC/Y5vCdNpz9Vli3JMVf7qmB7igEAYNFii4LctHbFrOwmnKAMx5BKwHdp7nbKKoC2
 oSYcLYQL2E+wnjGSDuqKvC6CcvZk2AeooeBW4htxolMSC/I7riil65aiEZEGJMEesLlJ
 aZmMt9uds5KPQGBla44pADuiH/mmjqYYPF2c91EQB3xb+gDDnU+Nthmj5DTWeE/4dNns
 Jl3w==
X-Forwarded-Encrypted: i=1;
 AL+hErGrN1voHw/LM0KTjhaFj4+s3YgUbHjR+JsHmZjs6PjxJv331O6oPWBWhyJiM2PSJHxXN58opFKlu5lHlthl+dI=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHf/AA3+gSZ0W8eRkp49bedPRvLtN12PM/B8sezyU8gXpPE9Eim
 X/gBjHA0FQjN5HyjxhAMnbqYNo9f/NHjaF+okExPXh1KCKfGRTN/SVuYNFONfywj+P++L2XJzqJ
 7TqGPSekeNMV+29lzEV6tbHlcSCgyOL7voJrk1jBiM9ZYQXZSoBK2m2pOv16/BQ==
X-Gm-Gg: AZFdTZdy0jvtGtSSCbwYu8oHFqMMV1iB2OKPISjJkz06fnV0Xt/6TrDcjpBTKmDnbXd
 rFuIySSWdSwQp5CqyKDGFv6CgDyo3fVly24pswn9KrRCp0UcsUtmZ2kOXi4RHDZs7ZupVMoPi3B
 FoBqmjCCdGL2uQCIAf03LgKqrE1p9hP0RVZmB5opqBRIDBbFCVYBruEis+L8BVHJ2Gzf0bdgN0a
 w4jTqcFKgsDWFZnT6vaHSplPkG4KLB22fJaZRkL9Dtw6wZYYs0/pHVlHjh5HZe8bJD7tpyJySUK
 6qcL1AqKdJs/fVEoqYRG0yFDBuIzDshA0H//TXR3jvRGU4uZ/RFXXWwSq3RHcqTso43yLcKY8Nj
 dvznF6CTFumzIheQjw9ub3ZRl6jCMXYlxc4h3ZqhJZsWTAV7bwFf8IhzWnG6FfQoXRdP/04WqQ+
 Z8H0duby6rPjIc68f9
X-Received: by 2002:a17:902:c942:b0:2f1:b893:6697 with SMTP id
 d9443c01a7336-2f5206a11e5mr2232895ad.22.1797413999036; Wed, 16 Dec 2026
 01:39:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com>
 <20261117145522.1910636-8-stani@google.com>
 <DMXRYOOJPIXS.1DIGZP64RMRLW@gmail.com>
In-Reply-To: <DMXRYOOJPIXS.1DIGZP64RMRLW@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:39:47 -0500
X-Gm-Features: Aa3M54qlSj07sMOSVBR45rLizYNO1WAgu8ooARcXO0YPIzL-EOu0jfDRXrGF7tE
Message-ID: <CAMGmCKcrgigM83HpKFm2E=EO0V2Z5Ae2W-Sz-Q3Ok_wX-CYq7w@mail.gmail.com>
Subject: Re: [PATCH iwl-next 07/15] idpf: psp: add support for fips compliance
 status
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

On Tue Nov 17, 2026 at 3:40 PM EST, Daniel Zahka wrote:
> You should think about exposing this with a netlink uapi instead of
> making userspace parse it from dmesg. Maybe PSP dev-get.
>
> I would also suggest moving this to a series after the PSP
> implementation. It doesn't make sense to have the PSP driver API
> implemented over the span of two separate series when stuff like this is
> in between.

Agreed on both. The patch is dropped from v2. I'll send it in a series
after the PSP support, reworked to report the status over netlink.

For the uapi I have PSP dev-get in mind too. The device returns the
CMVP certificate numbers of the modules which implement the crypto
offload (none if it isn't validated), and the list doesn't change while
the PSP device is registered. So a nested attribute of the dev
attribute set, filled from struct psp_dev_caps:

  -
    name: fips-certs
    type: nest
    nested-attributes: fips-certs
  ...
  -
    name: fips-certs
    attributes:
      -
        name: cmvp-cert
        type: u32
        multi-attr: true

absent for the devices which don't report their validation, an empty
nest for a device which reports that it isn't validated. It would show
up in dev-get and in the dev-add/dev-change notifications, without a
new op. Does that look reasonable, or would you prefer a plain boolean,
or a separate op?

Thanks,
Stan
