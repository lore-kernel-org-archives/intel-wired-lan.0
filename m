Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23D2606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=di8uLaaq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njaPDGnp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CCAD080742;
	Wed,  9 Dec 2026 14:07:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y7nS-99dOV36; Wed,  9 Dec 2026 14:07:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 32FD480790
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796825241;
	b=BmwJP2QcX3yXI8EGPxcvGNxBuVSVNw56CAICXIcLpFgjoWGEiDl1Lqd0nlqm05oULR8x
	 O4AC9DwyW1THnfbmigOKBJonsB1/WGKC1Zjk8UkhBvvtrmgpvDdXws7WRWhspREo1qH/B
	 ph9ODpPg82fmkSY4UjadjRZrwOpnWpIzGYlCuLKax0AoM1HbvD1w9oPcP7FcY7Xn9cWbi
	 5qWsvT4dazu5/G5PwmBRiHqNQh918ZtH3c0dTMYbDxNkZbJuUBLtL8thVW61hGIxG7VWw
	 HHrj0Dy0bOo7M6FAlvXtIaO4ln/jJUakGI/RwuVGkVIba6GuVX9TxKc83TV6ksGAR8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796825241;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=KvQiR3QTPDCUS2kc4UQBTlk4H0HSp4H6a4aa6kD2rLk=;
	b=iAMvBOAybe9Mua3QHPbFmBHPozBuOYbTYs9s+i2EXrXCPc/SOUIJ1Db5qnOa1nTki3yE
	 0lhQVOXQevJgK++sKtdMXQQO7bGaL/PG6QRH46FDKptkT8h2EJAt2BMFQmOLcj5frrIUV
	 nPhveBKgiXKJT1BQLgr/1VLLIRF5cwwAYoDbhb0G1onkkpmbDehXbwem+nuXe6Wju27tK
	 sa5vJtxyx1muzJVuBOXuCfDNql7wji2mhzOMPzqRDKcxF8kEY38bPfqQXpqUNzC+uq/Tf
	 /eXf9J8hbJzpt3/ssSw+bxJuQUttCZ2bP5AUvtKyhIl5BpkIhj3komWbL/kfLnXiVHA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796825241;
	bh=KvQiR3QTPDCUS2kc4UQBTlk4H0HSp4H6a4aa6kD2rLk=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=di8uLaaqB37EBaSbb0vhLG6+klvnHGSD2TVnHmN3jOLFwm+HEjuc5y+FaHzKvTUJh
	 DVc7xTtGnPOvQsoEbXeXCZNJ4LumEx49qz5FCiKKL7nnVnpAkXZRIuwVD5lAoGGrMo
	 gNYCV+shfNAggnsxwv813hUesDZ6fOEqYerdkfkZ+GdaIxgewV3r5ZaiNfUaJPAu1I
	 Odo3t1+esYoURqBlhEveC3aIJiNCuexgAU5O/grPCEq/6PpCvn+1Cf/1kszHc/5bSg
	 xmaoFMh6h0It/c1i4/QpVPIYj+Qb1SdpSYcIKNUUFR6OB9u2DVpD5ns6OMqNK8cdzt
	 jicyl6SjwhzKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32FD480790;
	Wed,  9 Dec 2026 14:07:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CE1552BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:07:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CBC63605E7
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:07:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jpHHRLhC4sAG for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:07:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 22B0A605DF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=njaPDGnp
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com
 [IPv6:2607:f8b0:4864:20::629])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 22B0A605DF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:07:18 +0000 (UTC)
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so5068995ad.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 06:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796825238; x=1797430038; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KvQiR3QTPDCUS2kc4UQBTlk4H0HSp4H6a4aa6kD2rLk=;
 b=njaPDGnpxUglrEeA5GpucJHC6nrDCATbYgNVj01winphqtMMLzHwuoGgLGmkU1GvVr
 voNJx8gaJIRvy35h68YRa1dXfsJTVOxFKU0LNUQymOGl/52IPyoIFClgtlNAEh3ixjnJ
 R5KeBBWXGUdQ6Ght+N+ElR/blvxGJ+rSDPMnRlW7O67HPq7DMZ70SORUUvSCdph/WxA0
 twE1cvi1POKSAikTa8nIHECcwehGZnUKNORbGTrAF5YMS+J4z0Wf/tcOcKW97Gfn8lGM
 Cpoc44xIBb2vEtDhftTDfWgZuKE5THAvIm30tw7+X8Rdt71rnJ4HHgCYwDOmb9QKaRcg
 UTgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796825238; x=1797430038;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KvQiR3QTPDCUS2kc4UQBTlk4H0HSp4H6a4aa6kD2rLk=;
 b=ycV3vDxaZqpA+htj2ND1e9AYKTKESIu3DdqAWzPowpXjkUXnDgs9OZ3uO8GiZXhNRo
 pBl0jdEOWE+KwdgsoIzhiWczduKYrSm2EKE8l9QS2V0CQewvGtw0dvO7/+SA74ci8DHi
 prgFGWOsz4uxUo9oX2YaJ7cMwM0ypOttOlVb+yG5CnmpVez8Fo8Pm3IS12c8X1Y6Pltp
 k/133CfGp4lzfo7riZjg+p41jbzvtkszQsQp4yejD6Lhz2tRzWYQx5KXErGJfvL4owsF
 Kb0mjqKn7xxw+++pp8njPaWnVnKU1Dn5r6DwULPjl4ukjJSXidPF9iWO/+ugl5kgDIUt
 ezhw==
X-Forwarded-Encrypted: i=1;
 AL+hErGtfgtbz0TspN7XX49Hc7ypH0dFPBXOeDNhqPJdYll6nT1YRZRG6vy3EtfFgtP20KaWM6KlLZuEqdQ7VH4GCzQ=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGXLVz/n9gZ2ngcv798KS0LAmGocSEnFFKbJ7QFEF4sn7I4qdqY
 u+GLDy8RoK4hPPX4lSLyzAeIFIGahNiZiJCPpHSMgrCTg8Vnin301DrP
X-Gm-Gg: AZFdTZf+tFLZlU9saxsiQNCE+9qPsuhsrEtP6gMWk3WUY5Nd0PfOjOtHMDfuvXier2X
 APpiZKjR4T7HXC3KjbIFTv/Gnq4Y4FsHTcN11U7JbXuWLleaJvGyKq2ZP0XRb/O03Qx7jUJKPnO
 UYBgvZcZOF1tasfCXEkXk7tImFy2UbJhbOkgyVKd2AT1Sl9a0lGu9mF87jSCq8HzrqnNwFuF7Q0
 S4Ra/1FR3gzv2sxUynC7NyPnAk9X1Plb+3UG+JHC5rvKMW0Ow3BiHa9sP2Jq1IqXGs1pFIQCO09
 8iaiiJciaekfwfMbv01dNVnjjqxXHc0wnLA0HmvbvLu3G7+iCas9kSxt4Co0iW/DF5Nfrpb8wCF
 +StAF8JUpIsZohuLaqj7+M9nyINQgoTeZEuiNtKIWt2zg0YJWuTXafuCQRhb4hDwSGlyFVElEb+
 WP0+YfCzi+447zLEQu2+hWq3bk6HpWK600qZ1jb7fGpVtg1MvItxiz8BNSHcYvNdlbpeV9g7U94
 KVj/bg8xenwqGpujd1U0DNqy7mbjYzxFNOjEnO5jMowdXyLADcGBknhyF+4V+7vwPZ/INB2YKXZ
 8v0eOKJQvMxX86tDJISsfduOaZ9zsVTTxrGcRPUW
X-Received: by 2002:a17:903:144b:b0:2e9:5ed2:c394 with SMTP id
 d9443c01a7336-2f42c596233mr26775405ad.44.1796825237700; 
 Wed, 09 Dec 2026 06:07:17 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3b5a44sm17240645ad.20.2026.12.09.06.07.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 06:07:16 -0800 (PST)
Subject: [PATCH iwl-net] ixgbe: report active DA cables as direct attach in
 ethtool
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Don Skidmore <donald.c.skidmore@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:07:11 +0000
Message-ID: <179682523132.1752600.56310336593378823@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

ixgbe_get_link_ksettings() translates hw->phy.sfp_type into an ethtool
port type. The passive direct attach types (da_cu, da_cu_core0/1) are
reported as PORT_DA, but ixgbe_sfp_type_da_act_lmt_core0/1 are not
listed and reach the default branch, which reports PORT_OTHER.

ixgbe_identify_sfp_module_generic() and
ixgbe_identify_qsfp_module_generic() set these types whenever an active
limiting direct attach cable is plugged in, so "ethtool <dev>" shows
"Port: Other" instead of "Port: Direct Attach Copper" for such cables.
The link itself works.

Add the two active DA types next to the passive ones, as the 10G-BX
types were added to the same switch in commit 483dd5f36f89 ("ixgbe: Add
10G-BX support").

Fixes: ea0a04dfc1c6 ("ixgbe: add support for active DA cables")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
- ethtool ETHTOOL_MSG_LINKMODES_GET -> ixgbe_get_link_ksettings()
  (drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c), phy.type switch
  :323-335 (SFP+/QSFP+ types) -> inner sfp_type switch -> default branch
  :378-385 sets PORT_OTHER.
- hw->phy.sfp_type = ixgbe_sfp_type_da_act_lmt_core0/1 is set from the
  module EEPROM for active limiting DA cables in
  ixgbe_identify_sfp_module_generic() (ixgbe_phy.c:1625-1636) and
  ixgbe_identify_qsfp_module_generic() (ixgbe_phy.c:1940-1947).
- Effect is informational only: wrong port type in ethtool output; the
  FIBRE supported/advertising bits were already set and are unchanged.

Similar fixes:
- 483dd5f36f89 ("ixgbe: Add 10G-BX support"): added the new 10g_bx sfp
  types to this same switch.
- 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): same
  shape, new enum members missing from a translation switch.
- In the same driver, ixgbe_supported_sfp_modules_X550em() and the
  82599 SFP init code already handle da_act_lmt_core0/1.

 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index c98c440ccb20..3454a27fdee1 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -336,6 +336,8 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
 		case ixgbe_sfp_type_da_cu:
 		case ixgbe_sfp_type_da_cu_core0:
 		case ixgbe_sfp_type_da_cu_core1:
+		case ixgbe_sfp_type_da_act_lmt_core0:
+		case ixgbe_sfp_type_da_act_lmt_core1:
 			ethtool_link_ksettings_add_link_mode(cmd, supported,
 							     FIBRE);
 			ethtool_link_ksettings_add_link_mode(cmd, advertising,
-- 
2.43.0

