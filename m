Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971ED606A32A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 27 Dec 2026 08:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ol/lwInA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jijo2Vdf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 662654051D;
	Sun, 27 Dec 2026 08:08:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zsnyTnOUdy1I; Sun, 27 Dec 2026 08:08:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AB1B84051F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798358898;
	b=okYTzTp+kSX6Fz+xiUlgX3ARjybMI9RulA1Ozw4g5JPBKfoSspXqixRx3YwHiabTkVZP
	 1vFGsNd2UJSQ0KInx8J/q+kYaWTphz3Thpb99BXjrwCBYNGQgzOjH9LjxPvc/NqZdtfN6
	 4pc2odjwWdy0OWnINjl22iWWkPmkXE1kfLlA9xuKxRPPfSZZZlUqB6YhSTBV8BZMKsy0G
	 Z89al2jEUxysdyyRfOjv+orPrHQ/foMXcai0lbrIEF/AHNMgLAtKv+j11yMKbD6XIYBbx
	 qwwycPkDjW/6yoGsnpJqcIoxL7KXGYySEXSIE638KJo8g4sVEbQtXlTOVOZcDYNGM7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798358898;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=O/XHRYbbOzpWgvVhqHqdb9ibHYMecSNLEATAOBQiyRo=;
	b=g6HoX5lxTjP63Ztx9OW702cp4+WzbxKPFHdIKnbUikKhXtV7Bfzu6SXJadE1G7uHIp17
	 nc0DLI11SG0BhlkgeVyICIcHkTIblEeMSKlZLk899X93vQM6hF+LBysL5Fnr0+nj5u9yg
	 BEoXib2fMl4SMfcYtKp7e/fJci1oxXnLz1p2+oVNOVQJlx++pFcPdfAHirOtBw9s9MAlj
	 SIvD6IZvquljdmvYOXipTDSkiZLoyfeOZi8GDoZrPs8Odcjlsu2bBxrwX1sSwLw8mmhaI
	 kSL8NaoZIAfIkJqWCMa4CUIYtOl+sCPrnKW05D0tVjjQ4yp5fPDSOhar99SvCZmdBtQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798358898;
	bh=O/XHRYbbOzpWgvVhqHqdb9ibHYMecSNLEATAOBQiyRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ol/lwInAJnOQCQ+tr9xgfQ2N1No5U0gFCm2iAAzEPiwwtlMO9qv2+x9loOgAVoK6f
	 klC8U+51fYgOsLeVQbtEQmwwlru43CdzFshUrMPigWNgMevintPKt94m+jNHmpQbhj
	 ktJL43EiRSve+Crn3IygX5jLwUa1xrpeKYh1hVc8C/+o5JtS4f8ksczAyiN/Qalnvz
	 0zGwcEOBo4UwvTgr86z3RTpgQABD4ZKPJzdPsUAmnvyNGNALV5lI1oBaIL3T8TDzab
	 mOvLyy/6LMOzlmNWu2p87edffSdbgo4uifnhsGq6m2a/eaTPct/ht0zLnax4FPKzsG
	 3+kHwCF86gl9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB1B84051F;
	Sun, 27 Dec 2026 08:08:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D82D143
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 08:08:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BDBE8605C9
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 08:08:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id psgB4-omYLsU for <intel-wired-lan@lists.osuosl.org>;
 Sun, 27 Dec 2026 08:08:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E5A7B605ED
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1036"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jijo2Vdf
Received: from mail-pj1-x1036.google.com (mail-pj1-x1036.google.com
 [IPv6:2607:f8b0:4864:20::1036])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E5A7B605ED
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 08:08:16 +0000 (UTC)
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3bbb040e424so2153706a91.0
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 00:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798358896; x=1798963696; darn=lists.osuosl.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=O/XHRYbbOzpWgvVhqHqdb9ibHYMecSNLEATAOBQiyRo=;
 b=jijo2VdfQGVqiJoHYSVN7OD1CfC0Xq0Pyl2izqNiqbfGl4JpK6QDGw70BmFCHkgVwU
 JZRWrC2mpKF9Tu3jcmPD9VH3lit1Gps+AKJAaHht5WhYqIXv6bwcH5Rvhll0y4XQRZaW
 EYLe2gb8kSm2THM4IkQk9gT1x+0Q+LX2JIN87uFCapchvzF/Y6KE6SPyTLgF4Carv/Jw
 sEpm/BAr9YPfNweDiE6f3NoT4x1UuLBeKgLlNid5HbM+/NoN+Ym3At/TWR0I1ZqvuVI1
 mkut8t/oif4F/IWI7tZGaG1V5QLXzP89CnRfsYMhrNXvhxTZVuQ8jRxQ+5+FZPeDRRc0
 fQ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798358896; x=1798963696;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O/XHRYbbOzpWgvVhqHqdb9ibHYMecSNLEATAOBQiyRo=;
 b=XSjSRxmRZBlqhgFDK4dzGhNXSpGIsV3SKT5c31fY0yCR5iULVTUsDzA4exCbD4+GOV
 wwTZNFfbTrPrcBIrgS1s/vAFKycPPwZsDj1ySGIAWeFu5tMqrqw/y7iZQ40bgFDXvQbN
 dC9qBz2OenkvNL4JdWkCEcUbwRnfFccgnq1WydCtHtpyYKZa9T2XWCLMZ4IJWJ9Am2Se
 RQVTDWrmUOyauKSAl3OdDqFgCZzzEt7GyWmaVAtgaS/DHxJL1jyAAvnZxCUpJADxpIZg
 wqZkkGeAPFvsnqOha/EHFKN74A35+kLcVnT+rCjsfdyWaTyVJjg59QIDzqVc85PLyqbe
 HAdg==
X-Forwarded-Encrypted: i=1;
 AL+hErFmnqlmXt8RCnTz3xTd0xbqe74ZlhIKhrYiyKfQmd1DNkE/Q6U5FfwqHsvOHNSK8a6enJkb8zXsK92aU4UIZZs=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEj5Re2utduJQBNBMfphVaNvpcLScRwilJxrxRxGyyQTdow/qrc
 +T1SFWcDOHBSr5pIBqTDPga9xG52Gowv+Z3ppKbMbpUuITtuv5wqHi2C
X-Gm-Gg: AZFdTZcKsSHuQOYojdHqUeim8W99WGgsO0jvrArO737CMpQ4/L30OWhZLnoBeLgLvWb
 fFC983g7ml+/ocJWv8f/+w3SV5cbslBbFF1RTHPWCvLgrK+ck0zDuUfrEQgc9tcHV5o8WU0w+YE
 LwhaNtuh8tigyl6reClWpex7+Ka97JKFFELsqaHXd3c9ObLE3PIQtbW5VOUKK/xWw81/nkm6P5x
 SW7NAPFx4+PG3IHsx4ptvwebLXMgCbOj/CS6MjG+LAphbjEX5GbqanHCPpDOwgux4n4c4A8zIia
 q2q32nOq8D0F4O/vzwoTRkGb4bSfIdzYgEdbbXAPX/cQRdiITYR3N8xczHhHR4jS9Ddb2Th7876
 wurmNUUTbU0yZ/SfjWDuiibgLVS3LojxgwF++hydK4wbWA97POPcBz0+jxgWnZvVLdZrgCtTNo7
 hEs6/+r8QczxAaGAwWJZmV/csZbm2A9WrifUcmDGm82v6m3xX5Kjivz/3q5CiEKQEeEIdRY1KWK
 72FFRRfZmHKAYnmOf824IudTN2HPbrsYo4H5BGMqJJH+//97smKeYAxD/Hk0fVV4mKKbXk0ykC+
 vkwPcCdNUZjjjMaZJRhdOwIXNKg/OqVRAb2gMs0bP2e0UoBH1mgs1FpOkrcqYw==
X-Received: by 2002:a17:90b:5806:b0:3bb:9c2a:a259 with SMTP id
 98e67ed59e1d1-3bbbb4a13cemr12638650a91.19.1798358895798; 
 Sun, 27 Dec 2026 00:08:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb9190443dsm33082280a91.3.2026.12.27.00.08.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 00:08:15 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, aleksandr.loktionov@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] ice: handle 200G PHY types in media type and PHY
 type dump
Date: Sun, 27 Dec 2026 08:01:16 +0000
Message-ID: <179835847619.1229266.15363582470161065951@gmail.com>
In-Reply-To: <179818189086.179043.16583790172317675141@kernel.org>
References: <179818189086.179043.16583790172317675141@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Is this enough to make advertised modes that include 200G settable?

No, not on its own. ice_speed_to_aq_link() also needs a SPEED_200000
case. I sent that as a separate patch on the same day:

  [PATCH net v2] ice: fix 200G ethtool speed to AQ link speed mapping
  https://lore.kernel.org/r/179800900787.3076131.17741693885420815262@gmail.c=
om

It adds exactly the case suggested here. The two patches are best
applied together, so I do not plan a v4 of this one.

The ICE_CFG_BUSY and link info issues were there before this patch and
would need separate fixes.

Thanks,
Alex
