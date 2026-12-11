Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA43606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 04:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JfYbTusV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTCqL1Ir
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D26A60672;
	Fri, 11 Dec 2026 04:54:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jJ2z1WF95HNT; Fri, 11 Dec 2026 04:54:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 022B160650
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796964863;
	b=Fc/76laT12YZPQjJCM+lniOtOoV6wNo9dgURvG+VxMUFLhQnz3RhDIx7RQYBqGz8/lU5
	 Dx7Zj27lIEiWuyGZt7ff+SISu52RFU96Cuup/Tg/GP3okvU2BFF0Ey4gRRS5N94CrGX4I
	 +fLmI02z0xkAuWBSzWmhqQ2PIVHL+ozUjwb4rKiV5g3lTbmBeIIoC3BMHc+b9szl3UGpb
	 ASBDjjKArJfO8nCriuxMIZp9PeWIBNhkxq/amFJKbNjCrIWDPLJCxZEvKv13lKl1vV3Ys
	 kWCu5nfsp5viLz9mlVzjK2I1TumFXeNLmY9N+XJLn1+gnCxAYO+vEiWucLqmA1j+kxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796964863;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=TJQL5IFnAjyJfYH4ATBFubHbwDxI2jmm8Gm3H+XsjOw=;
	b=XS9PladWPmIk3GAkHLZhO9vheF6ku4GI5G2yGXPTk7HSM5K8eyO61LV3xQx3vlYgcv1D
	 1THt0wPyPuZ107YD9cgWIptM9v618xygX/0Nm0+SItL2HoqF7GDOFzCaTpEK3r7h9pmjB
	 H1x31Heoxfv0NVB7xgnHD3aZXEMAvBTL18W1YNvte2FVDBuqNUxZ+jLv1mamqUKfdNOTJ
	 uyU/IXqJ1NEQs/ozqti3snsB4i/3kp99rdCm3DQk7qhpjEK/BHVR8MTodCk52E3PBYxbB
	 oYRBgo1UWctMXc+7jng2/ThYRXkx5adYBkPrkBYSyVBzHazid1Gxq133AZz1k5ebwWA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796964863;
	bh=TJQL5IFnAjyJfYH4ATBFubHbwDxI2jmm8Gm3H+XsjOw=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JfYbTusVQw5+FJ5KkgBTMNz5D4JrPas9uqcnUEZOaop3gTwsd2pWae3eX/4bZo82k
	 09woseDI2lKDpVyRoIA8e/LxT4UwZX9jcc+fGO14yZps31LU4Ts5zp4jsavCg4x4x1
	 j8Zji6uwoXhp32HdxdlpKomFhYdxAcDWisGjmhhy44+4g5J28VTWdEtlK3Z3TowDHx
	 iNRE+a5VFgQ8bhPnAu/F3C1QoQ4xPlBuPgtdSYSZbGiSIX36z8nQmhlgIf84FjI5YK
	 MLD+72YBhaIwn7ygaN3SP08Qc8qMSGv9Yr9dN60Bx1mAhb9u1CUAToJ4LQLMinAEpD
	 JWmF8V4iI7jkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 022B160650;
	Fri, 11 Dec 2026 04:54:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EEE0B426
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:54:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ECBDB40719
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:54:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M7FgVzjNSSBF for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 04:54:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 14ED4406F2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1031"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1031; helo=mail-pj1-x1031.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=UTCqL1Ir
Received: from mail-pj1-x1031.google.com (mail-pj1-x1031.google.com
 [IPv6:2607:f8b0:4864:20::1031])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 14ED4406F2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:54:20 +0000 (UTC)
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so156513a91.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 20:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796964860; x=1797569660; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TJQL5IFnAjyJfYH4ATBFubHbwDxI2jmm8Gm3H+XsjOw=;
 b=UTCqL1Ir0wLVWFaWp3zgnpoaPLLnCtFgJ/gCjanagPbxz/uLZ1hsidecw8EHtXAHw7
 zujysg+MEUrq/Vb8Xf8yYvJ0PIzDVPsytHkoiC+FKRiqlzXiV3ToomrhvYbjGLGoc2nP
 yUC0DBjm/yjyoRbNG9WptSjIvAYXVm9bP6LcJq/Sl05wAr9luD1ngN+MtNj6Ca9fzmv5
 vLbr/C86dayMYJcHdDUuIXbsmMCLf0q4jv1TGaZUWDrXSMTlLdCi59vyOJcalSnE+eoq
 GdqZWNMjHtZx0nKYU263DLrPTx4fFwvamjDew/Hp88ogVNa4G07yEDgYacqJ1sElL18u
 sKsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796964860; x=1797569660;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TJQL5IFnAjyJfYH4ATBFubHbwDxI2jmm8Gm3H+XsjOw=;
 b=BFeHGXar1WqgoWt/Pz+GOGJqI300IAfxk09a7TBvb287BdcHX8jO3oCaV5xfCSmlwA
 3TSFyhQFkKthMh+uUmF93iiw1g21BkBoaZCN3Ug1BQIrZcjvRCts1A4fjVSMtJwNH45d
 5Ezf36XCgN5DeR7yczR0TTrFRs2pyR25riW/D4H+tBMS9+sSv7X0cF/EfRmmtuNcPnOq
 Dtx3poTfmq6bcGd5Oxd82U75UFuACHeJqg7AfDU6j3d/2yhQhplbrLnsk3upEqJkXofj
 UjtBBifF7WqjjOXxmbw9JGBwT7UMqiw/nXtRsl6EAi3+uTqwrXxvxUnAie5GRkYZmt5N
 kBRg==
X-Forwarded-Encrypted: i=1;
 AL+hErHAZkLKgA69VmwMSqgAT5zOBF/nvsFBccggCJbDK8Z/57/1llueZvVMkVL8B3vC5RCZ71GM1cqo8AFJNWT5Vmo=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEtSe3cTLHKU8oQK3u3Y0N9ryAhwQgkeD1HUui5U+GZY9oZviZp
 hNtQ9fRiyxp70Kp/UFJQ6mKnNXWqehvEG/KvKmjkRWj0w4IUGg7eS7Bf
X-Gm-Gg: AZFdTZfCyqHtk+OuHrJVSFA+8M09i6ng5vipWH52ZpoRRaSiDZGtBh0mnz6KOljFdqz
 gQbLUE89+wTBZaMS47UaPPe5eMHgxwDqsV1skxjNVCK1/dxKYyVJB5GrYSZ06TL06hXfqfO/wZb
 zQe40Jry9s4rZtR2l4xwv03eQ6liFvGN/GPN+sQQ4WHAnxMdtPp0Xpu7hAbH1cq1rNo4PkzktfR
 wrCX93YtVbkFkrcxWU3FvdZPy7korPYYM6Wt8JMjKodcy7/V2I5a3LGmdlh8fWxstsilcsr/dmc
 a1i9VgJe6va7cNCfWPVTDEUhl3yl6SM909IRxjGVDJLZEU8hIzn8IPILb/p30ghdT3YmNf2JnS5
 DL6hRHITB6kcG1tfQJIBAmkInqN28m6OyjFzKR6sdUCaZEWxnGHJGfzCCvr4z8yWlhb/8GUQUM3
 CZA7i6kkSfsrHgKBTItbw/Kl5tZ70xXvpihcOOY/vr3+09cF5SYPe6uT2P0GXHnZWPDL9gwsJ/J
 dGJXvY6JTUoyn1bUtsh2sP0OsGrt7DbVYEjufMXeJJWmtyeiiTRtJmxwSB8vw5l4pKLCEVUPeCC
 r+o/R7b5jLiWK4Hy1hi6KYVLj6JxgNpOrmkw9N/j
X-Received: by 2002:a17:90b:584b:b0:3b7:e593:8b10 with SMTP id
 98e67ed59e1d1-3b8ba6ccd33mr1056340a91.9.1796964859914; 
 Thu, 10 Dec 2026 20:54:19 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf3440b4sm1317727a91.2.2026.12.10.20.54.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 20:54:19 -0800 (PST)
Subject: [PATCH iwl-net v2] i40e: report media type BASET for
 1000BASE_T_OPTICAL PHYs
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Jesse Brandeburg <jbrandeb@kernel.org>, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 04:54:13 +0000
Message-ID: <179696485370.2234001.6506571797373415653@gmail.com>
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
I40E_MEDIA_TYPE_UNKNOWN. When the link is up, i40e_get_settings_link_up()
reports this PHY type as 1000baseT_Full, but with an unknown media type
the port is reported as PORT_OTHER without the TP mode, and
i40e_set_link_ksettings() refuses changes with -EOPNOTSUPP while the
link is up.

Treat I40E_PHY_TYPE_1000BASE_T_OPTICAL like I40E_PHY_TYPE_1000BASE_T and
report I40E_MEDIA_TYPE_BASET, which matches the link-up reporting added
by the commit below.

Fixes: 48becae60f7e ("i40e: Recognize 1000Base_T_Optical phy type when link is up")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Fixes: point to 48becae60f7e, which added the link-up handling of this
      PHY type; be405eb0e47f predates the PHY type (Sashiko review).
    - Commit message: only the link-up path reports this PHY type as
      1000baseT; the PHY capability path lists it under 1000baseX_Full
      (Sashiko review). No code change.
    - v1: https://lore.kernel.org/r/179682504540.1751088.2207882516178221625@gmail.com
    
    Similar fixes:
    - 48becae60f7e i40e: Recognize 1000Base_T_Optical phy type when link is
      up (added the ethtool half for this PHY type; the media type half was
      missed)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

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

