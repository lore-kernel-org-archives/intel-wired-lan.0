Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2265C606A684
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FUEBNb88;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnVQN1CA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 04206808AD;
	Sat,  2 Jan 2027 14:11:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9FjC021v2SES; Sat,  2 Jan 2027 14:11:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 59739808AE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899113;
	b=lkjFJUjrSuhY+qjX0gHS6RGRkb7An9pjq5nmPG6JK8PsNGQEqjgAqqKanyM2pjUgz6yS
	 JzZB8lhHrJSaSVAPXrzRq+D55K8YwXmWiYGoD5rDaSbLnH2zQMrlajIGjCbbZSgZTJhfq
	 VxZTzwqZHsHiLUmmCNLFEVYO10Z49Eu+zxtOYeZZb3vnvbqvQz+Rnw86tOvAsWv4jOb+Q
	 1VN3ZwGUahwY5xcNX8RoFgCCDfpy9n9LnNrrs/rQ9AhTcBBa4nXoL/ofZ3ChQavFOjWJG
	 QL5+CgDOB5oRtajeEZdhBDi71iUE1/C8ETh7amd8OOJnYMHfvFr2I4K2vuDbxiUVf3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9gHwGs9VXpRv5uWk88Mqk03YA38+qhnQB3sRIRoCVXU=;
	b=PP0vmANLvgm/RNzJX41lcZowCoqLlcOb14sR3oNisE8NYL7oWPz5H9AoBWeHQt5AxCGb
	 tDA/YFNtVyIWSfKUwKxrx+MBsgkp4CLYs0Tx7dzi8QilC08N0mbeYBbM2Pmwo6PPTRm/7
	 oDjs95BcDVVPtnzJQsTiFdgVOVpkvd7nmlKDusSmqlZjHaaL3CVgwaaisRhmKgo4CvAuQ
	 ITruuvcXQJ4VGunKA5HtGZi8UH40Ja6MwFBd3UyCpzGLNsOzhfuLUEMd8WuaoDiOuNwSW
	 TAXHgITxIg+KMU4UurOyuG0nqO6qjXTQ/iKHwNA3AonZ1W4noQXQtwTnZkS6L7bUVMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899113;
	bh=9gHwGs9VXpRv5uWk88Mqk03YA38+qhnQB3sRIRoCVXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FUEBNb88GA9vmy/uGJXTd0L4EQE/0PA7HVDIhwuEuihtCs69u7nHsXQqWMHFM3sST
	 WhPrtTWphBKaJASmhP1T7E8wNG9CnAntyRpM7miDnG83UPRfph/6Kp10k8wkspw4im
	 nJvwRwB78LNQeP/z6mUq+1mO0x1e0EcUKwcVfSOwWxFVXhl+6f8ieHjD9JZYYNO8Bt
	 OQ6aklUuF1YZ9adIG229LVhwJCvedd+7A/OQ3Nh2rhSnyZpIaxKyHsMxlj1+W7FT/J
	 CTM6eP9gsLHHXtbqOKCdm5Mms0CQNSW2TPOPOU/hRPMyBKGLbDAZ42AV4Fow7NLVmF
	 D9yJG076qglBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 59739808AE;
	Sat,  2 Jan 2027 14:11:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5AE8F3C4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5898140346
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wiSG7zMLoNkR for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 14:13:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 67EBC4031F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mnVQN1CA
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 67EBC4031F
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:20 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so5029392f8f.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 06:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798726399; x=1799331199; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9gHwGs9VXpRv5uWk88Mqk03YA38+qhnQB3sRIRoCVXU=;
 b=mnVQN1CAifJdBxgTBY9G45cTUG7mmu56H5JasSzqWP/364a7YvoJa+uYuaHm99ti5v
 U0bCXAxJC2QZVgDDZjRAvMmtBqR3hBMSANcU+KKkLGZUpr9k4t/Ire+TIiw/7g/5UrYg
 c1heYudn49kyKDpy8O1JlnbMrRQK5U8nnXElt0d/F3xNT9zZnCglxyEIhhHpiK0VMJQl
 p5QYUcTTUmbKrZjHwTWh61cptHiHH+7wDii2j/SHynxuf9ZAEKOPDfGRy0Q7fwQHb4s2
 xNosK3G9srQlb0vnjU3nMjWgz4rV90AKKqisvSvO1cLngqtyumD5heQZxSu/mTuCQ1q7
 k8Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798726399; x=1799331199;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9gHwGs9VXpRv5uWk88Mqk03YA38+qhnQB3sRIRoCVXU=;
 b=Y3bhMBsloIm7lKihYAl7GgE7vvhXO+JNgK5IYv/tMuXMvtizrwdCc4dMqjLiR/sak2
 x9FLLW6pH7tabnFn9Zl53ZQmAC+CbvkXOV/niTZf1mMLOp5XUTn8haxnMQWqhEu9dZJ+
 1VPDxeCd5PX4rcnnYeeKKPnnXobKTRTXaB5hpcgQtC7NROM/qMpXPEY7KUb+xnzKTqLt
 V/UAxfmGUGiv5SGNl59wQ1/Rv0EXjgU9Dw3a6zw84Dj4x9o6nXvS0p+dmug9zSB0uC5v
 VU7CXLYty//egK0yOj42bT05mHaSxlKSclNoRmoYCphQTjsEa1ilG1zNvyvic6dYgLh+
 ggPg==
X-Forwarded-Encrypted: i=1;
 AL+hErEaVBu6+B6WBI/cf3ES0Lw2xoEJZAku2iySjWQFEhTZsuedO5WoZ7+59FJ+VqMIB3+1zjP+dXOAWGCejEPmJ8w=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEszDvZc/vetA5nvdpGf8U1gvp1fmuEWmFUesqztU763+xMsZoa
 M8l7FTcsaztEcZl54lZj0UPnT/2IZ855noMkmuf4SJydtF7B5AmNYUEM
X-Gm-Gg: AZFdTZf8Hx3fg5NOlSasUFN7/fp5Ulhz4zVJdyoDNX9TXbwYoOReo5nUfj1dhXJXy6E
 vNIloleVIFmq+ReK+TT2wp10zyR0AHbPWi8gTafkmAl36AbPdQT8bhk0CJb0JcxMx8mRV9v2ktc
 yWEYQjkCYF0ungV6tFhz46x0BhIkuOwik3JuWtmo9Ce9T1yNC+8dpuGvgj+/0lm2k64LqTFzJHt
 KZcO7iESF3IzbVyZ6NJpMTYP1c7lvH5i6Jp9LmA2S+7q6bEo3rgPlXfR6JfFCp7fgFtIO/TvZm9
 fUkiQUNmuH7TnVVdCy5+jyL9bbATL9qgfSTNv2wLbxiWRbimQZkBQUXbIkAL6Iqjq/PvMJdiJ8x
 QLYgI/Be9o1HgGG8G8jZr84LgE7w90FPRe+jt0FSZ3x2UP2K7qelLDmT0OtRTMf8mJagXagfOuv
 tGjmAC4n0Zulnz15d+t6RuttA59+HL7mP6rI73OytW2TlyoV2Whb2VBWpvuiDRXs1mss1FBNcP8
 bwsvueQ/0kmit8ty2sCjQPn1a98UAFSon7LIS7kA0JXqT68Ci+nuG6oAfwRbEHno+3jIt4av+CA
 G6S9LxvXm67OKehIWnm9GbtBZbNNS4U=
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id
 5b1f17b1804b1-4bdcf896660mr437998845e9.15.1798726398751; 
 Thu, 31 Dec 2026 06:13:18 -0800 (PST)
Received: from metepc ([2a02:6ea0:da08:3030::14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm70405369f8f.42.2026.12.31.06.13.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 06:13:18 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Avinash Dayanand <avinash.dayanand@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net v2 1/3] i40e: validate the whole ADq request before
 changing VF state
Date: Thu, 31 Dec 2026 17:10:06 +0300
Message-ID: <20261231141228.366722-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231141228.366722-2-omermetekaya0@gmail.com>
References: <20261231141228.366722-2-omermetekaya0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i40e_vc_add_qch_msg() updates vf->num_queue_pairs, vf->num_tc and
vf->ch[] while it is still validating the request. If the link speed is
unknown or a rate is too high, it returns an error but keeps the new
values. When ADq is already enabled, the added channels have no VSI and
vsi_idx is 0, so later requests for them operate on the main VSI of the
PF. An untrusted VF can use this with VIRTCHNL_OP_ENABLE_QUEUES.

Finish all checks before storing anything.

Found by Sashiko. Compile tested only.

Fixes: c27eac48160d ("i40e: Enable ADq and create queue channel/s on VF")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v2.

 .../ethernet/intel/i40e/i40e_virtchnl_pf.c    | 36 +++++++++----------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index 74b6c0ed84..f0c896df31 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -4094,12 +4094,6 @@ static int i40e_vc_add_qch_msg(struct i40e_vf *vf, u8 *msg)
 			vf->vf_id);
 		aq_ret = -EINVAL;
 		goto err;
-	} else {
-		/* we need to allocate max VF queues to enable ADq so as to
-		 * make sure ADq enabled VF always gets back queues when it
-		 * goes through a reset.
-		 */
-		vf->num_queue_pairs = I40E_MAX_VF_QUEUES;
 	}
 
 	/* get link speed in MB to validate rate limit */
@@ -4111,22 +4105,26 @@ static int i40e_vc_add_qch_msg(struct i40e_vf *vf, u8 *msg)
 		goto err;
 	}
 
+	for (i = 0; i < tci->num_tc; i++)
+		if (tci->list[i].max_tx_rate > speed) {
+			dev_err(&pf->pdev->dev,
+				"Invalid max tx rate %llu specified for VF %d.",
+				tci->list[i].max_tx_rate, vf->vf_id);
+			aq_ret = -EINVAL;
+			goto err;
+		}
+
+	/* we need to allocate max VF queues to enable ADq so as to
+	 * make sure ADq enabled VF always gets back queues when it
+	 * goes through a reset.
+	 */
+	vf->num_queue_pairs = I40E_MAX_VF_QUEUES;
+
 	/* parse data from the queue channel info */
 	vf->num_tc = tci->num_tc;
 	for (i = 0; i < vf->num_tc; i++) {
-		if (tci->list[i].max_tx_rate) {
-			if (tci->list[i].max_tx_rate > speed) {
-				dev_err(&pf->pdev->dev,
-					"Invalid max tx rate %llu specified for VF %d.",
-					tci->list[i].max_tx_rate,
-					vf->vf_id);
-				aq_ret = -EINVAL;
-				goto err;
-			} else {
-				vf->ch[i].max_tx_rate =
-					tci->list[i].max_tx_rate;
-			}
-		}
+		if (tci->list[i].max_tx_rate)
+			vf->ch[i].max_tx_rate = tci->list[i].max_tx_rate;
 		vf->ch[i].num_qps = tci->list[i].count;
 	}
 
-- 
2.43.0

