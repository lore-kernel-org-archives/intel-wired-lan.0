Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17877606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 06:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yk9OnwVg;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=WYBrzQ7A
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E40EB8122D;
	Thu, 10 Dec 2026 06:27:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w7hG0OX8QatP; Thu, 10 Dec 2026 06:27:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2131481235
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796884064;
	b=sBxP0groJiH+elZYTKPwpRhx9Gnmtdenlz3eYJySU5ekfQIYFQgmNElK7+Nq9i2ave9m
	 kXalAYABQ02zRa0N92ble/jkKk3bBoqUy6MuNoXL9aCIHk9miMd3gnyGBYl3N9vsIxFCo
	 Q/jwzPoBhHLoXn+5xZIy1v7IkMH1eYJ2RzUP7qH1+OVEQjc1uMP5s5HQCUgaiRfz7AbHo
	 3p+IctQeAN8k76qC75tBs03QJnp45R4ylYoBvpVAH7kiaQgtLQMY1xtD90vedVP77Cqqn
	 SHnM8eKgJXcl4hutmXypm+mSdMpuQC9areDWwKze2uB+92PtydYHcmWJwkjE71WaOyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796884064;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cBEUXV1a1ZbGti3nGGD9cZFsPetA9ljXxUmd29/XlmI=;
	b=Qgvd0FUu7FyQMSipZh+MYwHE3iWTvE6HZZ1RhKnLXoHV3Mtu1HSqOqM4gppzrNz47imG
	 Qnse0LYCIFzeKcF/1VaY6KP48aK3YwhA7BjiDsFnJEPzv13Blf1GPedrrWKFkch6yP4G1
	 eSBLftTHGoxWNMTj8pSGaU94TDUmjRsvvJk02SafRMvcY4+4yGhpeuXF5226AUIK3WcA3
	 Gl4X2WRP3oBKYgt7SwV7SFnTuA2acTtysS790U4YpcGfx3fcQvG0O2hCZY6cAfAI4juOm
	 4YDjiq74DVZIowGKCaOl7EmFSdWwGsxd4DJpIqKElGUd9jCiiRs2e6AjkoxTZ3YI9aA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796884064;
	bh=cBEUXV1a1ZbGti3nGGD9cZFsPetA9ljXxUmd29/XlmI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yk9OnwVg6h3MIN3D3oRZkADwZl/WeFdgxvg/seLNtSzv8IAX/LBeeqYfomyf76ImX
	 xYt5sLdgs00o+3zZR+5X/7CxWVnE1+CsmfCh3vdH5KLQUryvNNlRDviBRB6byUeaMb
	 kKAguhEzCW6uE6essbBKoLnusH1j1IXggkpukOW0buDY+H9HuCgA4ZonxLYG0rThsS
	 +tcdQSkp0yq46fHt8Znq3bTSmYREDszzdQXZ7G5oHgFnwtcb5am1idXkbCmN4fLCfs
	 EWCN15puNtgIuvIYW3v0vDC1wLTCiHemZd2JXPubmU48o4aHLFPn2w1mVRnxCT5st0
	 TtF1mGdE7vZrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2131481235;
	Thu, 10 Dec 2026 06:27:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 24460317
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 06:27:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0A492400FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 06:27:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q9AFMIHHT-n3 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 06:27:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BA6FF400E7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com; envelope-from=an.wu@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=WYBrzQ7A
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BA6FF400E7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 06:27:40 +0000 (UTC)
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 57F2E3F991
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 06:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796884058;
 bh=cBEUXV1a1ZbGti3nGGD9cZFsPetA9ljXxUmd29/XlmI=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=WYBrzQ7A5gTCcvxZR5QehWJEY0soLkWmCSax6ys+bc86i7ZKP3YqS2CPHn/uEkehL
 PjBnh+mrgeS6Y8tgfARF6pW9HNY83aXxmK/mAj3Tdg84kvZ4GZo35jWJWPV/1LOnkI
 XYGj/WGeoKm+vZChW46VgODagQEfIMxI/Tl3B2LU75Ur9woJm1pwugMfZqvlqbaQyd
 3V+FyO3H5lm+qqlmy9ywZL1kWInS0qp1DJ2yvUEsRn353ycYPR03Kbn7/jaJnEIHTe
 8pbDE7ZSO2STLtqIm1TvDuXi4oQzQN7ecVQKEwsfwPqkLAtsdLPE0RoLDrkZaMSHuj
 wDy7DVtWb4ZB2BxRbw4mng1GAeYQFx2Tgqm3yb8kwEVkewv47nkikH8v1MAQ/KpE1L
 2E3I54MP8+4juJ0g6lHGOJ/zvBlUDvvgvVobqXpsxPfMkAgvb5N3T7JKC4R8bwgvBA
 oft7HFI+Bh4RtozOHUtTJ7ULeOWpNTL1GF7E5lE9aIfBUfBZJmeafUoPe9KCmbGr0h
 vBc8JefNVf+pAcUmOk82kPkRMbgAA/yeFUP0HC0zSBZWzldcfSxiIXJftKtopVlJFB
 MyqxEqpCdwciQWVjqCw/773Gz66ivD+4uYzYNUcDfZh7m8E+D17kakBkpjqRzQgvR/
 zsrXRZc4GXOVxWgOzCyLIQaE=
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e148305674so271473b3a.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 22:27:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796884056; x=1797488856;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cBEUXV1a1ZbGti3nGGD9cZFsPetA9ljXxUmd29/XlmI=;
 b=p6ewDlnQsJnzIoddSVR/nUIUOxPu1co6Vgqic0bwGlhtYPpofww72E1gJbDtGXzbSs
 qXmqrss81kkCAxax412gsh+3gsBEjFgtiLkFeUuQdMGDbMQ8IQ8CQDsVdyK46/bLteAA
 rLWLwB4FEyTPkyAIS1XfbLZgoJFAPtbmzPDxeUKXMg3hwdKLdZIPSPyXPpdPOH9GfRcl
 S4NulE0lC2SqHfwsko+Z0wNO53K8Hcsmj39Z4hlarAKz8DfCiVmuZ2lNFaxlB/1c4M2O
 Pza+AoDA4I42WXkYLWr8oclB3JG2t/hXXdz/9rMDIvDKz0CaoKaXWXkAkJ8aX7520c1b
 Gl4w==
X-Forwarded-Encrypted: i=1;
 AL+hErGeQ79NDYmTqyDaGB36n70PNbBY+Z+roGhBH0ELgNj/UJjpXFU4WPgH0ZvParNizxqTplAPkEpv3l7GxLt5+Yc=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGL9Gg7L4wkY/nfyrJBJTiGrpj9oqTVYP3rBNubUlEkvn5yWRS/
 GEA26QpOr63rlKBouLwCDxPjY/AZzdy93VR7Na64W85B1hXXvJgVv93PuvMD7t/Bsr/lQ5GJlcL
 c8ZM31XSEuvd7SEwTyHDnS04KXHRGtKf+6yzIuHax/aNMNAX9kzBjC13vovdSF7JOz00DojoVzX
 MTPb3DV+ukb5g=
X-Gm-Gg: AZFdTZdDOlkU7V/rae/dzthWdm3QfzLnqndzBMjqH9MzDLAU5TgJXwgSI9n4YltpiXL
 noEnTSsv6a01oxqwMbsGmRWVIWO7mXY0wGxoXRtts+8cFM50KXMS0fCGVJSnbvn9qk6C3yIK71i
 /w+azsDPfq51JmaJKMErUhlAkOmyw5vqcbT/oG4ibM30CVSN+6VjP+GVrymltEWDNvIc/MaEd4R
 deDZ2V+XjGMTIAlcVNWWwBe9bzvi09fYtm+DjrtKlhsLPA0WhAopIPl4Ba/aENmTXqBOHENcoIM
 8BlVhIUPfJUsx/LaEYw0GthiUpO8kD8Y/sR9XSObke5llxijG/bKbvPKrSaoF8k0+wWAA+1Gsaf
 8kEfCPEVRZoFtxuuvf9+Gt0aM9YDgo5ibuoiND0sw4ABFXuNf6KteYmCVph4CgbrR8+vEimHOSZ
 xi7qwav7zygvJXn7S3pdf4pR9MLCvknNDBT6HKXMb1zyg5FpPJVs2QgG/9xE/sknnIMbFUeYnop
 HrSHo7ur5wsSZVOSXJIlbSgXrbIRaeVOi1Ymk87yj9g3uWG9xI6w3vXeYAoy0l4o8fi5x8HyH95
X-Received: by 2002:a17:90b:2d50:b0:3ab:a188:b898 with SMTP id
 98e67ed59e1d1-3b8703c8749mr8104200a91.2.1796884056504; 
 Wed, 09 Dec 2026 22:27:36 -0800 (PST)
X-Received: by 2002:a17:90b:2d50:b0:3ab:a188:b898 with SMTP id
 98e67ed59e1d1-3b8703c8749mr8104174a91.2.1796884056074; 
 Wed, 09 Dec 2026 22:27:36 -0800 (PST)
Received: from localhost
 (2001-b011-2008-63d2-e2ad-839c-8d60-1b1f.dynamic-ip6.hinet.net.
 [2001:b011:2008:63d2:e2ad:839c:8d60:1b1f])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d35858asm2385368a91.4.2026.12.09.22.27.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 22:27:35 -0800 (PST)
Date: Thu, 10 Dec 2026 14:27:34 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>, pmenzel@molgen.mpg.de
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: add Dell Pro 14 systems to disable K1
 list
Message-ID: <axpGVq35DvkwNkBw@an-XPS-15-9520>
References: <20261209011831.445883-1-an.wu@canonical.com>
 <772a18fb-ba5f-4929-bf30-29f1d15218bb@intel.com>
 <axkOu5fb0pSnve7K@an-XPS-15-9520>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axkOu5fb0pSnve7K@an-XPS-15-9520>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dima, Paul
With the patches you provided, I got postive results from all affected platforms.
I think we can drop this patch.
Thank you for your patience and review.

BR
  An
