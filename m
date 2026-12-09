Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46D3606A684
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9GtpYVzt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qz/h4EMk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7FF3B605DF;
	Wed,  9 Dec 2026 14:06:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VZNa3RRHGLmA; Wed,  9 Dec 2026 14:06:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DBD43605E7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796825187;
	b=KTxeDWwXxd9lsviSU22dPWVKXUuw4RvGTBL22dccW93lzapYMZwMr+sHtMhDmvBjHTyi
	 AOnCej8613qd4UIy0dsKoii4PJz9ZXXRgHoCCrQWUxmthq5olSoLoyorASXP3YIuuiqSa
	 7IPhEnqW5OQwJeAJdv7AGCTGerqi1mlulKLv9SCeG4CjsPbHe60KpElLbLpR2aKXsESQS
	 U1X+NAmW17cZ/lNy9ahFCOZf0O6lKE489yzwSV0DbyBBjsEVewQku+5ylAxCW3eFRxO26
	 MX8u9lijUlxtrmvQMCV4HFN8pDtNEjHq86JhHCGbzyZ1c42pwNi2v0fbyTWOBXK+y3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796825187;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ewKkcRW3HlAb+KHix2DgC1JFv3gzH/tqphapVq9pIa8=;
	b=Bf0t2r52wSvYB4pSvAh2LV4lOSIP2U9H9YKJ5dsKvJksVbsDzLCCXqBkAW+yTKy6fJ/k
	 9f/H+c6IFqfMqUXrkPeHmbpDKkCmFFUXWmGKsgsBSnbVguXcfpTa97aGaDftzv9fYEtKZ
	 6Z4uGYpiPyuXC/VjnWqJnxaK1rCWP8O2XyzGe902SgeVgZMmaCQWsSAaA23ziUyiU2CoK
	 hZEsO6DC7rDlNeLv/5VH971XlYtozfs4PteJwf/hmK7KALFsQopXuZw+RYS27/WMgiB+x
	 iVOnT4IDKCzzFZzfE8YAZTSSUqfpxGPTYLBhbMbH2gGRvbCALyY/hJohMe1p44j2inw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796825186;
	bh=ewKkcRW3HlAb+KHix2DgC1JFv3gzH/tqphapVq9pIa8=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=9GtpYVztyIA0xnyWjOVtdUOJQHjl1D+TfdPf9etCYB/pcG1wKRV7U8RseLkazrS5k
	 MU7iZfLSByycG45466cf02inXV1vcztQxqg7jHmcb6EHDAF0H9Yoi0byb5sdN5QHgh
	 I5HT2uqU9/kNdI5SVlIh4IvUWwN5YlOAHXeBZz3Ul3TERLfqmlmJcS5aEvzmxfUOXn
	 t0mHyGDOefPVP2uxqkrxWR0TTEjL59ozyjiFnww94batETJoJd3fv7CdSFkJJ5icZc
	 8AmGPwpifrFAXEnr2tHUoZLNGfNl4EHuPN5JLF6SNtFP9gSond1SilSbghqmy8gMNB
	 g0ExXL1+MLj1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBD43605E7;
	Wed,  9 Dec 2026 14:06:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D05FB2BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:06:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B647640103
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:06:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wibphzFJ-CWZ for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:06:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1F24A40076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42d; helo=mail-pf1-x42d.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Qz/h4EMk
Received: from mail-pf1-x42d.google.com (mail-pf1-x42d.google.com
 [IPv6:2607:f8b0:4864:20::42d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1F24A40076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:06:24 +0000 (UTC)
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so519064b3a.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 06:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796825184; x=1797429984; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ewKkcRW3HlAb+KHix2DgC1JFv3gzH/tqphapVq9pIa8=;
 b=Qz/h4EMke6d/2e95+SKhYXdkSZt2OgxKtDR+Dn7xSCffQ5VziFVD1uFSwmr/4R47bZ
 0YUjZUyfOUe7AIjltkrjfdnZvL0JCHqlv2l31z5yRkBBYUHOuZVkTYxe+26CkTFUCM/d
 juYS3EHNBmt2Cb+xvcB4J3I7nlI7wyERDHkDtuVs0dIlHxZp+WokaIwK89Qm9d9gJ8AW
 5RY1a0nlnKQwkKao7QlTvYR8Pcg2c6NeEfVIpbw08YaWYKErxoN56FgnHq95/uCC/Qdp
 o8T9CWc3apeI/4HJKfkIKYQzhTGFcqy5AxnnnOIPpf1Z0TpGA48STuILokSiGbaEMO8e
 YQHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796825184; x=1797429984;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ewKkcRW3HlAb+KHix2DgC1JFv3gzH/tqphapVq9pIa8=;
 b=D5J2zYkx4H/r8HCSwJPiNo7QhOB/l2jyFBVJBfnBk3/T3s+Fc9t+cAol7fwEedKupz
 xz712QYymNx4f0LF2pbBULab9WTANx4tUzp6gBBsvy6+v1aFZsXiDORvR47wmv8w0afe
 RsGpHf0/3u2YGYNyWk0qzkhPBNq5tHoFtJxExewYwhc5FTSYR0GcbdLlOrytrjXeDvVU
 Jd087rdg2vxtMmUFQA3myMlQ0c/AQ26YQXPokx5AdlZ/3J3M2QWdunw2fIZ8JE2c11td
 8Vd38HgsDezmDLEXP0yLeE53qA87qKLAyoFUOHxOzILbuFAHjsNTJmR10HnGUy9H2t2S
 Ir3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFEucqum4XQZxfPCYHTOpktKzsT3NdIARmsBR5haLmGKZoWkxas+guge35RVaaNmoWM8Q8lWvtaprweMIo4lW0=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEu6uiQn7hgc7IrUukyor/0hfzCp6b8lXVHciQjqSSupTi39EA7
 sJLJLXqRbjbEMh3hTPUINtVno2LOs6fe0l5d1Fev+buWRaaCdfKZnUyq
X-Gm-Gg: AZFdTZeKFQSEiZIXTgRGqU8egp/ygWF3df+Ff4ZwUficb2WjOctNWQTbDDWhfoOeeAF
 7Q3Vx4H7c7VmkGTLcCp2RwhDIEdmPp2+hRXlBdixlprP1D9uhfiUPtS3F2fh85G5oLbxAzF+zJC
 yy4gpnbUJshrbpWlZjeHDsj8ez4j1z1+fXxnsZl4NoD9uNQNPTWaUFW2HscP7B9+TemzHPsv91a
 //KbgVEDUFHYzKvQA8VR/kg5nS9WYKW7RcyD+o8eDdfKgp40KVaUnz6Btjt4esfoK+vCL1Wuz9E
 3wRgFYFOG+MapGGa2n1+duhEEFxFe9AN0gsUMnjqCYJFKfZLzH7QqyAHPHO/efMEpOPxM2BikkT
 JTbx3MJvTP9APhdaT7DqQ+7ktYGd245noczerzjpSvCVPN2lgtlQQ9YVSH8l8z4taH3Q8JK7pPc
 4i/gtsn7F3S+bOyG/MfQETfGlkYqSwOBypVAk1WUjf7C1PBzB3HIDmaU0thxq/A2sxAVATQCWEh
 mSnkMYFkXPXKR7rqrui/MVgt9k6J8aHGj9VMdZFPEp1IqfmVBQ5QNWPDM7IfmQ1SsA72+NYqoGv
 OnjseSCsZb8xoZRDCu4i8lLhSXN0q2n1VGToWSsh
X-Received: by 2002:a05:6a00:3c93:b0:882:7bed:3b3b with SMTP id
 d2e1a72fcca58-8e5000a2af4mr2914621b3a.36.1796825183848; 
 Wed, 09 Dec 2026 06:06:23 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fcb5d2bdsm1728106b3a.54.2026.12.09.06.06.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 06:06:22 -0800 (PST)
Subject: [PATCH iwl-net] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Mateusz Palczewski <mateusz.palczewski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:06:16 +0000
Message-ID: <179682517631.1752025.8370989447810280025@gmail.com>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

In i40e_speed_to_link_speed(), the SPEED_5000 row of i40e_speed_lut checks
for ETHTOOL_LINK_MODE_2500baseT_Full_BIT, a copy-paste slip from the
SPEED_2500 row. When a user forces 5000 Mb/s with autonegotiation off, a
port that supports 5000baseT_Full but not 2500baseT_Full gets
I40E_LINK_SPEED_UNKNOWN, i40e_set_link_ksettings() logs 'Given speed is
not supported' and returns -EOPNOTSUPP. Conversely, a port that only
supports 2500baseT would wrongly pass the 5G check.

Check for 5000baseT_Full in the 5G row.

Fixes: 7f72d923149c ("i40e: Add support for ethtool -s <interface> speed <speed in Mb>")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
i40e_set_link_ksettings() -> i40e_speed_to_link_speed(5000, ks): the SPEED_5000 row 
tests 2500baseT_Full in ks->link_modes.supported (i40e_ethtool.c:1188). Real NBASE-T 
parts support both, so the wrong result is only seen on ports that advertise 5000baseT 
without 2500baseT or vice versa.

Similar fixes:
- No close historical fix found; i40e_ethtool.c itself uses 5000baseT_Full for the 
5G bits elsewhere (lines 863, 876, 1386).

 drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
index 6a992df06fa1..5a4d3dea3f2c 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -1185,7 +1185,7 @@ i40e_speed_to_link_speed(__u32 speed, const struct ethtool_link_ksettings *ks)
 		{SPEED_20000, I40E_LINK_SPEED_20GB,
 		 {I40E_LBIT(20000baseKR2)} },
 		{SPEED_2500, I40E_LINK_SPEED_2_5GB, {I40E_LBIT(2500baseT)} },
-		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(2500baseT)} }
+		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(5000baseT)} }
 #undef I40E_LBIT
 };
 
-- 
2.43.0

