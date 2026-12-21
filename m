Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E41606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=A6Zr0J0s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxnYV1vd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9878D40569;
	Mon, 21 Dec 2026 14:02:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zJLxv5SKv0MF; Mon, 21 Dec 2026 14:02:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DDBB140588
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861778;
	b=NpsWET4QdpHrXIZjimNvKEdSkteGO8xQH6wHQIdU/zYxrVHtaiqkjYUTZbzBbtU8fB+U
	 /jlxQIdjIZW1j4GDWSSPyji/4iq9VSKREyd/+I/PEySSBosG4hY1WrnxmYG737/Be2KlN
	 cWFrQ2qjIkPiDAZhHZdRoE9fllQW+ImtJGVmE+cV7caJ47E5G1FXtGDBU+8tAj48FKhY/
	 EouugS5Nu0iRPeIbWe0eYS0gg6XTDXzBVn8nANfzP2U40CxWqobPLfGgFKV68IZmpV3fd
	 1WKmAWiCREwhdpGpfQC3Q7+FLw3gfALfuDbtwTIRRDXDR0WNLgAI5iYwOZscuqwhvZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8VvMwUDqArywoYoEsM+nBwXf50uz/gm+reHfo9jkMqc=;
	b=S6k7HBWCmIKtL+eH3ur3a5pRYqrLXYncqj472shgmXns/ibkXEdpGy1/RDWGLbXZ6/Yb
	 YSfHoaNGE1mz+rtUQp7WYgVyl63v2KnYhlssJ15vxzgxnRKTEi603SNy2s+JCDNVb+kqY
	 m5N3RnHKoSFVVnRatVo9GqILxjWaKzScEmft1pCpowO4iof5mJjtyLNteL9LgArRCBeBW
	 BuYFykJhLX+oe6d/e+JilgJIHdV904twLdlDmeeK+3ula8I1dAF5AHGPJ/H/HinSl36Iz
	 2hUa788mU410YR2Zr+4kcMHs/rCql3sDmiSX3hhihuwEehK9rBHZInb9xGhMwipWUJQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861777;
	bh=8VvMwUDqArywoYoEsM+nBwXf50uz/gm+reHfo9jkMqc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A6Zr0J0sZtvGSYxMGBwVMg/KkAYm5pfp7g0hKDv2DnxH0QiixvuqxUbOzG3oqYn2Q
	 g+A40BeG3qZJEVkttnL+q6QqT/U30vRlpfVc/liPvYddlKV8566WvIG43ACmAl2l6a
	 SiUjqaE5XrTfhJmiEzz9N382NSkjha/kWkT9ysaZEHGHZyg9YRAKnmhnvav/CSlkma
	 TAdDvhf1Oyz88wvPCg8yLFgh356NnmKYD2xRS7cKAmksrZxyv58jsOH4eiCJyZ4Kra
	 Abte6Ak+dxRXz5KKyBAbQo9JmhKSRhDXnxAKpPM6s/wvtBGhvdxEocao714wZdATDA
	 4E0mcP7abxS/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DDBB140588;
	Mon, 21 Dec 2026 14:02:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D12A5330
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B83A860641
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QZ_xKsuljEov for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 03:08:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0CFA760629
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1133"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1133; helo=mail-yw1-x1133.google.com;
 envelope-from=jameswidner2@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FxnYV1vd
Received: from mail-yw1-x1133.google.com (mail-yw1-x1133.google.com
 [IPv6:2607:f8b0:4864:20::1133])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0CFA760629
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:45 +0000 (UTC)
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b8f0a24ec2so7230507b3.2
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 19:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797822524; x=1798427324; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8VvMwUDqArywoYoEsM+nBwXf50uz/gm+reHfo9jkMqc=;
 b=FxnYV1vdWdHSOPnQ/1wmDCrWrDrv595u99bZ70r4te+nDjewtpY6v5LQZbcZys3vzy
 a1ecE3+aI43elr8rmgq3HWYViFj728D/RDgNbZekj56Da9aoPYreUWcS54FAPTWWndAQ
 92LnCpl7xttTW+BQ5wF6pZqBXQ8+mrJ+NmN32Oj8Wfa0GKqxCiXbn2OTIRnwdzbbeVV+
 /DPS4bqFTV5a3OMscl6U+MwSbPcAAR6smOPkz7pQ/gTDqQrQ586bQuVW+PWXikyP0ubV
 xka67ShbarU4RHbrdDhnGVwCW5s2lMthM6MNvPt3P6lTVBZ0PjNewulTBU7Nry+ZMr3X
 PLlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797822524; x=1798427324;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8VvMwUDqArywoYoEsM+nBwXf50uz/gm+reHfo9jkMqc=;
 b=NSwSujP8+CPJyyytHeSZg5bnu8WpZ0jtH2xlaShvTc6qMB1LKg0hJGbKdoo9r+bCC1
 ePs09jOb3Qk4u+9l2v2CHHZ/nOnqiJvvKOR9dEbMl/CDf/KErVQjpshHH5n4oo8QTO8T
 qAAdJLCLuU+WZogmLYy8VJcK57l+79/D3MMH1cvPUaGRL8votRnKHpnN2Lw8RrtHZrzC
 9zbecwMWyWSQD8crrSvqPKyUiqKoiqJsKUqg+ylDsf6tB4TkVf3B1rd2J3S7U/zMMDja
 IOTpMNqE3/5XYe/CcK4ijyWnL0Q4sGGnKkRb1tW5inIbRc7RPT/CL5IgKvSSQWWMFd1I
 gaPw==
X-Forwarded-Encrypted: i=1;
 AL+hErFGq660jpSc263pDKvFuhKCJebbYxXl75foGxYQSXUqS+Sxu45mSGXvhhi2Kyiu1KJ3v5iMQHLf83aAAj/Awm8=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHhbUlIyoI633oxU4Vj5HBxPwXIGyksOmuNYyPiIJRrp6rtCGFH
 5A4VSWw8WdBfhvw6GLbGgufkiVahQ8MZDQVX8SxY8hMsdlOgC6N1IJGL
X-Gm-Gg: AZFdTZfzDgICLeeWJfCGZvvNwTfT/2VJIlxlBtrAAp30ji+JNHhwMFlsejPe+IMta94
 sIzOgwuXn16Nb5j+87/4EXxyifGbV8q/Orkb1W7rcbZvLD6wV33OVvcP0XYjm8+unODez5weLLk
 +IRVAgaFDO2vBwuJAbvjQwWazQYTtqToUFw7qKjDNre5Q+ifj1rU3QRHUePC3XOH1U9Lkuuppuz
 HirG13R2FFqJPIUzeMtva1ieBzSKSERtNTaucdKzLkPLnDvXAyIDbbGhEWcGEPL529HryPfJ0t2
 x3ER6CCDE3EAR2fHyjO4QKoJWkoAg5w9q2nuYcTkW2O/YAPBrizh1BokmwmlRKWumpqBgIBtIEU
 91Dljga7iaPKyl6ie30h5r58gvicMpPLUtSVE2VjmjS/EpqFWP0GGyCLcxyyqUL2U34Xh70ADxa
 HJh6ql3Pu1VtuDt0+xO8/s7c2A36kIclFXYXyxc8HloR1c0AD+b/qDWiRHFyNZjNZjD4JghPRBW
 syWj2YPdn8c9oVApRmTJ9VSAzhySQFXhIdBX9RTM+E02a/b3NXVqLwJlxF1l3ON5Bp4I6wyGKln
 AwphBf/YmxQlI0mr/QikKcAfJHTiVAPrzrxTqnf879TgbsUR5QyCCDOC8X1Paj0kWVEF8kk9BrO
 pFrpNpzL3/3HqPJSgxMMCubZqf28=
X-Received: by 2002:a05:690c:dc1:b0:8b7:b6dd:f794 with SMTP id
 00721157ae682-8b8e4a74da6mr17659127b3.3.1797822524615; 
 Sun, 20 Dec 2026 19:08:44 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 19:08:44 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
 Przemyslaw Patynowski <przemyslawx.patynowski@intel.com>,
 Avinash Dayanand <avinash.dayanand@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Mitch Williams <mitch.a.williams@intel.com>
Subject: [PATCH iwl-net 5/5] i40e: update the cached VF spoofchk setting only
 on success
Date: Mon, 21 Dec 2026 03:08:35 +0000
Message-ID: <20261221030835.2626358-6-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030835.2626358-1-jameswidner2@gmail.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 14:02:50 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i40e_ndo_set_vf_spoofchk() writes the requested value to vf->spoofchk
before it asks the firmware to change the security flags of the VF's
VSI. When that AdminQ command fails, the function returns -EIO, but the
cached value already holds the requested setting.

After a failed attempt to turn spoof checking on, "ip link show" reports
it as on, and repeating the request returns 0 without sending the
command again; the same holds for "off". The check in
i40e_vc_add_qch_msg() that refuses ADq while spoof checking is on reads
the same value. This lasts until the VF's VSI is set up again, for
example on a VF reset.

Update vf->spoofchk only after the firmware reported success.

Tested on net with a KUnit run of i40e_ndo_set_vf_spoofchk() in a QEMU
guest, the firmware replaced by a stub that fails the update: without
this patch the cached value changes and a repeated request sends no
command; with it neither happens. Not tested on hardware or with a VF.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: c674d1250bfc ("i40e: implement anti-spoofing for VFs")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
What the hardware applied after a failed command is not known; an AdminQ
timeout also returns an error. The ndo was called directly in the test,
not through ip link.

The test code and the logs are available on request.

 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index a5b8cb9b4..3591e642e 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -4921,7 +4921,6 @@ int i40e_ndo_set_vf_spoofchk(struct net_device *netdev, int vf_id, bool enable)
 	if (enable == vf->spoofchk)
 		goto out;
 
-	vf->spoofchk = enable;
 	memset(&ctxt, 0, sizeof(ctxt));
 	ctxt.seid = pf->vsi[vf->lan_vsi_idx]->seid;
 	ctxt.pf_num = pf->hw.pf_id;
@@ -4934,7 +4933,9 @@ int i40e_ndo_set_vf_spoofchk(struct net_device *netdev, int vf_id, bool enable)
 		dev_err(&pf->pdev->dev, "Error %d updating VSI parameters\n",
 			ret);
 		ret = -EIO;
+		goto out;
 	}
+	vf->spoofchk = enable;
 out:
 	clear_bit(__I40E_VIRTCHNL_OP_PENDING, pf->state);
 	return ret;
-- 
2.43.0

