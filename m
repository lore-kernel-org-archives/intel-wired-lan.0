Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29321606A326
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 09:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=aUYlWw98;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GHFPR6BE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F041F82002;
	Wed, 16 Dec 2026 09:37:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W7v5Lg3JCUHu; Wed, 16 Dec 2026 09:37:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3BF5981FCD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797413850;
	b=Oc30NIK8Ct5Z+jYTVhXiMSkL/ZL2/wZgPLCKuTA3zMTXR5f+yJif74r4lK6NhouxUsye
	 7lggGix7vQ8fjMmTrefGO4z+8CCQz/lr96vM/FPpD9Rj6vCK4FssFdBRGo6s/85dbNeDU
	 qmjsoIIKNVobneSyq1mPkbR8GNhUWA94nIkZ5VwxJ9A/cxRmmU92evqhLkC6uqqA2B8ru
	 iOIEgZd++PjOj4Gk+cfpCQGgJC04jgRiYYmgpt3T0EeQD1OsBu/yjuV/q+ywdedK1hc6d
	 kjF/leeF/0kosmML017yNvqgddyum6mDo7bAIsXvolLiWBXK66HHGnruMz92ioNH39w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797413850;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
	b=cXsItlpKJuTAPV0/bGuoFEGtLkfbyncHkpkHjdHacvTLcvc4FPp0MA1+gh2N20FW95Hk
	 XvP1+XtaKmPUm3/k53mNACGtLouip/bpM+EAm9vWqopVOHtfEkn4YDD18GE60Ppwhk1Q/
	 kbr/DUl25eA7gjlVeeN1cNpAcPgUCJb6Y+iiueguSxAlhwIcVag8BtITssPYhbZhfl90A
	 bdCEf+2IcznHtqMQac0AJDk753UJZnm4JMmKXSGa3XcIC+cQl8IDzUch57CWml8MbXtA9
	 8Jhr3OeTsrWOol4scXUjHKNfj8onN9M4Ae2uFZnFuw4wn2Xx4kB6JTyVI+w7W+CDG/g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797413850;
	bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aUYlWw98w8G34Znkh0ZagK0SrMemfnpGty0jo0OTGulLQW0i3ZVWxHcoGLHuLDH1L
	 vwjhxNAusQLp2Vimacwky0IO6mZNTY2pl3oBK2s+RroU/8pKyi0YbtKritkcLkqWqj
	 ymaozfp6BCe7fZxiNTOa+4u3WhJgl2PXlsaZKDEFj+5Mh1iO1/QwrWmUVL07zr3n+T
	 CutLS8syoG3H489zOC1hgWMvhJfakKQSgwcJXjMqehfJXKZDhHnpPXenPdTjsZ8Krz
	 ePFQFNIwpBzn4bJqK5l5Eh4OJGGpXTWt3N8UMsnGX5B7pBaJW93Le4qlCXQvsXzOof
	 ZvxUhfCfp7e7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3BF5981FCD;
	Wed, 16 Dec 2026 09:37:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A6E524AB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:37:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 89C2160B18
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:37:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9QQ9R2mFumlx for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 09:37:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D184560661
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com;
 envelope-from=stani@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=GHFPR6BE
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com
 [IPv6:2607:f8b0:4864:20::629])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D184560661
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:37:28 +0000 (UTC)
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f0e8bbc7a4so46745ad.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797413847; x=1798018647; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
 b=GHFPR6BEf34YfDR3ooSEic+WUIRCk+GLXfpYM6kA71ozsIH/jy4/FaiteETSVuq2dV
 wrVRMz1poMZ5BFYy/rvW/HjVE9A46f0hczc7MzCWtbA2NvgMBZq2PHSK5qemF7O8A9OS
 YpQxW0zYATlx4+OCfIORqLIpb3p6bEaGpfmoTOyo/upNevRHKdvTO/64OrSXvqQLOOrc
 kFph87edYDAMlNfBiQuIDWenCASaWNAwHAN//nF6SuqiMatdGahCpNoMDmiRMGrTuDNq
 XF8RZ9/VlJHCkw3X/EpgQvtBLnw+5QREcyjuZ65k7tMaeZtrKGzuvbiGRFWXzxLoxukv
 UWDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797413847; x=1798018647;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
 b=beAFmkV9zXg3StflNhxMZpEYq3Z5csNacIUnRzMEy14CI0mkKhg4mSfEoI2YtPb0iA
 ysF3Fkjt/9BLYYohVKRO1ruCTEmBpJnlBCZOq9osTy7a0yduE0w2almcldtqe7Rxpgvp
 PvFmdePCPQsUlI+TQ5364AhAg9iOC2SNHU0LgC5B2iXyaQ8KmFDeWPu61t9RjkDSRdax
 L6LJqRSQeApIil4dguW05bsB30gwxGEHsi8whFrbStMlZSIKoChdEqCU+I8Mrjlp5229
 5GPWvLgpyuusW1mB84d0llC/VL5qbp8jOvRAtGPp0L4p+GNpzNq7xhTdThXf23ZWVQgo
 HNlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGUH5Ho8tH7t03KznVdXvpMy26Grxu/s84oJNdxYamGFrALtifO6tN0S1slUMw1xcv/CT8wsN3cJyHBgWEYTw0=@lists.osuosl.org
X-Gm-Message-State: AB4q+uER+32l6KYHkXKpsqmIZPQlYNM/jtJg1jBTn9uwcVMEVVcakHAM
 Nh7PN6BnDpN3TJbsMuAy3q0yegTlQzeTl8+uMVpJqAphX4nGoHExFarZr3KvFa49AtDwrUneYq8
 ZFSoJlo3zHrx5wdiUh6JxUEvvpIZPhhI5jy4k8ddi
X-Gm-Gg: AZFdTZekwvOITEx5qj5vK9EaoNzVR/e95kRbgn6dSXzBxjiVenixJ5+jy40Zq8LR0K4
 rAS9UZbIyLKhILRiQpSahrVdDPjuMmVF0gANfvJAfuD+duenwJW+TGlAzYH5pnlEKeP1Ys7V6FG
 BYaw7kbIBtfZhgpDw/TQhkoxTDoCQT2IgtsVZ6VCeyjOkKJcp9evG0cCUdBIeax1cIHELc3daeZ
 PDW+DY8LfIDjjAA7SgjIf+XCK9pyrUPGSCF3TLDlAaKbVPQ8ZC4977JFuOkfwssKYlkuEyP9OMP
 O9+Rsj2WoFwAN5xaNABnvu3FHuxzkF3POeaYELJiJEkQ68oRNlFuftzyZ/PY23Wvc6gDJxEpKeR
 i66QXpwv7ld5Hxiv22VFFhKppNK/xFFveE6nb//ZBEKT11ZZl3NXQ5yTZLYLHeSiDiW1QF5qvw3
 Y2uyX9npSEWxEhzTpM
X-Received: by 2002:a17:902:dad1:b0:2dd:8958:f8d5 with SMTP id
 d9443c01a7336-2f51ec7cbe1mr2564105ad.6.1797413846848; Wed, 16 Dec 2026
 01:37:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com>
 <20261117145522.1910636-5-stani@google.com>
 <DMXO0JIUCNYA.1940X1XHRX6SF@gmail.com>
In-Reply-To: <DMXO0JIUCNYA.1940X1XHRX6SF@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:37:15 -0500
X-Gm-Features: Aa3M54qdrcR8i7KeU2vccoy4ciDEfSS34hBqPhTNglaJy2neWQyxRJACj8HWPR4
Message-ID: <CAMGmCKfFhi9jfuKeuKW2YK-3HKHqb9WGss=srOUz7wc0AGmzWA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 04/15] idpf: psp: add psp offload initialization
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

On Tue Nov 17, 2026 at 12:34 PM EST, Daniel Zahka wrote:
> On Tue Nov 17, 2026 at 9:55 AM EST, Stan Iliev wrote:
>> +static int idpf_psp_set_config(struct psp_dev *psd, struct psp_dev_config *conf,
>> +       struct netlink_ext_ack *extack)
>> +{
>> + return 0;
>
> this is supposed to enable/disable PSP Rx on the device. It should
> probably either do something or have a TODO or comment explaining that
> the HW doesn't support disabling parsing packets as PSP.

Right, the CP has no command to enable or disable the PSP RX processing:
the device decrypts the PSP packets whatever the configuration. The RX
datapath (part 2, not posted yet) applies psp-versions-ena in software
instead: it drops and counts the decrypted packets while no version is
enabled, so they are never delivered as plain UDP. v2 will say so in a
comment here.

Thanks,
Stan
