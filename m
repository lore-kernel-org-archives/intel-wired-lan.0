Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F34606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LywNkMF7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eyZkMaSH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 537A3402F4;
	Wed,  9 Dec 2026 14:04:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DUtOSS_VcWEg; Wed,  9 Dec 2026 14:04:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BDDE540359
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796825056;
	b=cbUyncxn3eK4DUFXNfKDd2fUmRNEG2LkgQYLXPFlSzKgVWs8+c4SCVoi0ngVhSaiUwWC
	 60MHq3pUFGipcJ4WA1VrfCLl/vDirxvlmibaUSlw2BFi/BmM3enO1LUGu45xZOMC2DKpy
	 2Q2itW/hIiu4KW6LVwImj7K+Qxqplby4EB7M7oh25wO5qcRUd4jq+c5lBPu+ZGNh5ZFx1
	 l3YeITDwDgS5dEvcbIxX4cUxCyXwRPksdhYmGzu+7CfEOm2oDFRaLt4pf8KyTNV++fAlL
	 Rr8sgvCiydzai8DKBhHWmy2zrAWaZVSLCQiLt5RAQkzSCQaLJBrsmlBf8im5Iy+LVww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796825056;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ebny8HQzSsvTjB3vbnz6anqQULvVcqLxQzVPcDfNE6g=;
	b=U5+3nAw5LwdAWkCkFKKK1ODledKlFyVr2QsvAmkeds4E4yO73QLnlQIITckwfP1srnMh
	 D4O7aNMY+5FK5otaAou4tmAtTkW8iOxtU2XXAM6AL608Mn9C+HOAI8trsXN+WgsIQ2rGK
	 xQ7IeRHxqFFB6YXmND/4wBvVmW/mLHnFM2RBTV9C/oMc3uFZijC89UmQ+BO2N/XFTX1w9
	 OytR6klCGc0JUMmMLpo26Xnk2tT9t00N+CdZ66xNf3slu0LCZOepK27tdWO3EhsiP3Ff/
	 hfIhI9xg4CH3OdJD1zg+sxY6JapKHuy4Zg0q+juoutuRq+nx1yGCwUwGh0ie7J1tabg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796825056;
	bh=ebny8HQzSsvTjB3vbnz6anqQULvVcqLxQzVPcDfNE6g=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LywNkMF7i11LzLQKMnCsxw+xQ6qOPE23SeB8JgxjtwpncVrMdCUg9KrcDX4tL12du
	 zYuuEmd9ir4StSCOItHIwv4BubptTuyjdK+tOFjyhJEw5qzO95eTEizWLpVURVruOV
	 X411G91HYxLg2Kd2WqByFYW8kCQuSYKV+gWngKO03UQm4plwOhLc1OXeOrsvK+TeVp
	 ZdZjOYxglVzfDXH+GsoMtKt6Voez/lzRJLEs5OSzMutCChh5df7lBn3LY3EjHtJG4N
	 dSYguIoZyQwaHiUOU3oj/s2PC8KgjXMjz+bBimBeZOkFyfQ9m84gwatNEaAZGxtMe4
	 4ifQP/kTfUz3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BDDE540359;
	Wed,  9 Dec 2026 14:04:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D9504DD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:04:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8318780E25
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:04:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BD9I-af4Gubh for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:04:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B049D80E14
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=eyZkMaSH
Received: from mail-pf1-x42c.google.com (mail-pf1-x42c.google.com
 [IPv6:2607:f8b0:4864:20::42c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B049D80E14
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:04:14 +0000 (UTC)
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8e060f22dc2so580999b3a.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 06:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796825054; x=1797429854; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ebny8HQzSsvTjB3vbnz6anqQULvVcqLxQzVPcDfNE6g=;
 b=eyZkMaSHKnAahuRFd9/P7GbH84KuWTI1IdFoOsI/KciS62W0u3DN5k8aGK/jtvMYah
 JVGUgwTTHiUF5cpCE5qw+U59b4NbZi//Wo/5vb4arLG8b3IP+WlbOWoHx39OcJPbmQhK
 MTzRuzIMBGN5BXp5XaMpK+04E345BEuKDIImU0HSzChZMz7Tg9/UbWY1WgHSLaRlTN/Y
 wVWcIdxoveEtKU6512kuAb8zeHCs0cmgwXOdo0/00PeygIcyCqsff2+NHYq8NDz3NUM6
 96xvianhu2mNawqDz8fnVrM1sgZxh15oF6liAtYkMuiej5JpEgaks2Ehqd7r5H+LF0yg
 YbmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796825054; x=1797429854;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ebny8HQzSsvTjB3vbnz6anqQULvVcqLxQzVPcDfNE6g=;
 b=p0eF23z5+w5+k1NfE7i3KIjI+FrSxUQi6+Ve9G863sBTOz0BjaGBhfTE+N+7ZEz/CJ
 Z4B3rCihmwf/ttA5TeykobE34JY1z0fP3ymjb3MC2A71XkIALzLYSGFPGCfdm+AqjAsL
 nhhkwPoJbwiTqU437x5VVTJT5G0H1VjKnfkWLMzIGBZf+LLVv+fAmCHxYMyA5TyUZRT/
 bEV8QakC8dm8ohyjDaiKTv1Rt6PuPdpJ4c9OOJHL8CBDXBhowU2B0VHBAwA7IZZyRYRo
 kn90jZZYmb9I+XlwwnpbTFxPh4UatBOJv3kHscTFox6IHVMNVtErrRytrqnyrGo2/b2W
 YN6w==
X-Forwarded-Encrypted: i=1;
 AL+hErG2L4NZC9PWLMoEOEA+X40wz5oUCSouR20MFA2W4+i39jWe79Rt1OJ+q5yI5KiyBAtpGPsL0fGdSfhYV4RPrFk=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGvlgcfn27vSw46Bd5dGAGNWB97y8FuxPcElUHtZaElJbQsEi4n
 NXrIvYGYmWZ/UmaPqL8DWVnoj9fRrQCvcmV6XSDhZEe63DiT4bXfuTPH
X-Gm-Gg: AZFdTZc4tSJYbHbxrvsQFRKHhcgov2p7QllhnDkbVa2oYSqf8fN2m+tv95iAWcaHa5x
 GYjwgbMfLcxwbRB2lkju8gvIUm/kRamAGXL+aM0n6SCMD8Ne2gAgD70I3Rmx7E+UBky5EJ8k5iH
 UYcczUneNe+lVKa/xjc1trY6alapT1TOBgpv+o3HPQRHSrTKyZxD36T52ahE5fbWJUa42XqciEZ
 4NlPBOyqL/pOEhGJ2KZeovh+bIVRltEQJH5xkxHci48OiMCIYqqno2Ur2ACXxOq8DrErYOpHEqw
 zsUbbdB6EuCH4uTiU1f4wnLxocS9qaMcme96rNBCvhQNtRUWv/raMtjyrgL9qzzEhQ5tp0RgLqE
 saXpo3wI8wFLo70mOkcNJlpcl/oC/euBCNWRzBeaFrl0ZSDxY3Zexm2VcgbVt1s7MXzIF/JUoP3
 HSl9u4S4XRXkmvI91B46TXcu7sg71WHBGKIhN3X4ssa1Bs576xQmCy8OxHW7VUBp1WgH/7Mfir9
 sjU890UASbWJdq74wqA0ckYCnvRy4KdEerhYFml6oYRs2CFTAWHyjx22U2H2faFHtvvCVS05IHe
 Xw2x6Zvi5QI2BAzqFU7+uJ4qRXqAM7IaUcph7UXoTWgneHyBc6MXCB6uGZlI9A==
X-Received: by 2002:a17:90b:2d88:b0:3b4:1926:9eb5 with SMTP id
 98e67ed59e1d1-3b86f596c95mr2779875a91.10.1796825053528; 
 Wed, 09 Dec 2026 06:04:13 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b87342e483sm1964690a91.3.2026.12.09.06.04.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 06:04:12 -0800 (PST)
Subject: [PATCH iwl-net] i40e: report media type BASET for 1000BASE_T_OPTICAL
 PHYs
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Jesse Brandeburg <jbrandeb@kernel.org>, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:04:05 +0000
Message-ID: <179682504540.1751088.2207882516178221625@gmail.com>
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

i40e_get_media_type() maps PHY types to a media type but has no case for
I40E_PHY_TYPE_1000BASE_T_OPTICAL, so it falls to the default and returns
I40E_MEDIA_TYPE_UNKNOWN. The ethtool code handles this PHY type as
1000baseT (i40e_get_link_ksettings() and the PHY capability reporting),
but with an unknown media type the port is reported as PORT_OTHER without
the TP mode, and i40e_set_link_ksettings() refuses changes with
-EOPNOTSUPP while the link is up.

Treat I40E_PHY_TYPE_1000BASE_T_OPTICAL like I40E_PHY_TYPE_1000BASE_T and
report I40E_MEDIA_TYPE_BASET.

Fixes: be405eb0e47f ("i40e: get media type during link info")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
i40e_get_link_ksettings() -> i40e_get_settings_link_up(): phy_type 0x1D 
is handled as 1000baseT (i40e_ethtool.c:887), but hw->phy.media_type 
comes from i40e_get_media_type() (i40e_common.c:625), which returns 
UNKNOWN for it, so the port is PORT_OTHER (i40e_ethtool.c:1116-1119). 
Needs firmware reporting the 1000BASE_T_OPTICAL PHY type.

Similar fixes:
- 48becae60f7e i40e: Recognize 1000Base_T_Optical phy type when link 
is up (added the ethtool half for this PHY type; the media type half was missed)
- I40E_PHY_TYPE_SFI, also missing from the switch, is intentionally 
left alone: like XFI/SGMII it is an electrical interface type that 
the code leaves unknown.

 drivers/net/ethernet/intel/i40e/i40e_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_common.c b/drivers/net/ethernet/intel/i40e/i40e_common.c
index 026b35e5a000..4182f1ece870 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_common.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_common.c
@@ -592,6 +592,7 @@ static enum i40e_media_type i40e_get_media_type(struct i40e_hw *hw)
 		break;
 	case I40E_PHY_TYPE_100BASE_TX:
 	case I40E_PHY_TYPE_1000BASE_T:
+	case I40E_PHY_TYPE_1000BASE_T_OPTICAL:
 	case I40E_PHY_TYPE_2_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_10GBASE_T:
-- 
2.43.0

