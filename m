Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7A5606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Xl1B5Thp;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bokS7rR5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE765808AF;
	Sat,  2 Jan 2027 14:11:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ooi2JpVoNnIY; Sat,  2 Jan 2027 14:11:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 62E1780887
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899108;
	b=EF7otrErJn1Z8WIkEi9fgKFrAz+W+Q9pcl5vkGh4K/SI0oRHxnmEmDgXJ5noK+9vXv61
	 Mj4/jSXQq2tozqcvhshfTVsa9Fs8D8kZObaFrEKcD2OpD5DGX1WJlfXLr0KbMwVNf5X5Z
	 7u80HnXglDjXVVvgCdV6StNO2ohEOwx5YxLVvE1d4yO8iO/uu+M7DoWnYRgHQOc+lryfs
	 fyj3RJDsO2lMs1gl8PqXCbsHxO7iwn97oZ8g46glR7W/mTsgpjQ6ldGiEKFbK8W1LEL+B
	 tEI1XFWoEBXO7OaRJSIhUwwj72BNKaB7ChhpVUnu/wJMsaRlxccr0fcMVSf+z8QMRxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899108;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+ot5GsO6oCJCOE40WyDwn+wxBkbkaol1EoRUWRAwZuo=;
	b=gWx3nUCQRCSxwjTEBIEzYXUHg6Nsb8WeSGdEhTDfZtaodyGgLL2Lqulw2bCSWIFgmwFy
	 hEO4EORKcaaklhQjAH8s/vlpgyF9MyNdwlK33oIisKDF95OJOB00SI3FgXAq4SjgmOyYR
	 QlxytM1vCpZH9yUYQboScwDp9dgghLeUdGwfg5rPG22WIk4UAlYpzXmCSwdyb5u9Z3YhO
	 ZkHItuVkkU1nKLAx4tdRaYPCvV1IsQ6/JcObkeaJOTp662i7FxgWJlgslPSkcEE8RZwvO
	 OhdoV12EIUaD6ynZLEX+t7rSijiv8ehvRPcB/v1uKEkq2RuSSIyjw+VxDczyxrWmxZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899108;
	bh=+ot5GsO6oCJCOE40WyDwn+wxBkbkaol1EoRUWRAwZuo=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Xl1B5ThptHutNKf1j0X/Fxbr/8KQ4/J1povxruWtfu1VwAq3bvpybRSEzGAGWl+Qs
	 BGEKmU1d0tVy68c61GXvT/iVV6b6oKhoriVZrlPHN48OCOnRQFLcQTHg5o7RcNLkEK
	 4Mxw1yUjk6GsFHx+tK51NvYlfdE51bhlqnmqA8u0ee9iwlR2aNJzNzq3prt7v0gV3u
	 ntWXS5rVbWpdjQun5aAm79yadcav/LlUhdLbwiY3HgDinVdUpiFPxJ+dghtIhBs1iP
	 CLEBZosa1CCvbCfHiq2hI7ZnkG3eNLZsTxBqCQRj94V3UUDYpvTkqT6ZU74eCoadmr
	 MnfTU+LyDa0wA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 62E1780887;
	Sat,  2 Jan 2027 14:11:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BDC693D9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:33:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AF55C60707
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:33:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KbVN-xOxlOcj for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 09:33:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E6F40606EC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=dan@cryspen.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=pereq.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256
 header.s=google header.b=bokS7rR5
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E6F40606EC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:33:45 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bf34cbec06so27051995e9.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 01:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pereq.eu; s=google; t=1798709624; x=1799314424; darn=lists.osuosl.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+ot5GsO6oCJCOE40WyDwn+wxBkbkaol1EoRUWRAwZuo=;
 b=bokS7rR5ChTdb1Zs6l53Sn8QN0KIhJLT8suwUNAi1oU7Kgf9x/q5Kz/CVI9TfqtLcT
 ryh29ml4k4mF01EaIjMcCeDQH4iv0VnmmTZqb8ortX397FVhdB/ZN7SirpFuModjZWna
 Egb+QglG+9Qu05Yas6zMFV6mjDO38hm++SSGzQvouA02fqlBvxCWhPOeiOx1rT7w3CQu
 EBQIK2qlh5L88K/w638aqszuAhaMfr+3JvQe0OTXTWU2mY3PjfaQLRXPfdJdgUBXD08J
 FX803RK3IWTmt67EAYDux7wjwHBSK27XZvXaHKRmWxRD2ksGbFBw0IkobJ+kItAa+VFv
 Pi3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798709624; x=1799314424;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+ot5GsO6oCJCOE40WyDwn+wxBkbkaol1EoRUWRAwZuo=;
 b=cOC42aoVl1WMCwyF9oguN1hR9g7lNBC8TNrcNMTleRNAGgniPGISdrVjWcMdGeaTxb
 tg3Mpq46vEG7/lG97eOkmoyfB0fb99nX2BmBOMuZTVhOEKe0ndZDadJm6i1waxLBqziB
 8R6tyjszgpLkKbEZ7UA8skLHntv6C87uDlthiFlJ1I4jlsuEqLO7FoIpzpJnBh+7k6Em
 x6Fm8pcvPEhlbWPPzD+xBzBfyEPZtOFgY5ASJXbNLtfYxhjmtsKZM/gPHl3xryZybtcR
 0I0T0MivOcl0w8aoU38Y9EL1Xrd8zDQZ+U4SX/5EBddrfi93Bi6LwFl8BMJxxWkxyoMK
 EIlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEaCGdUAfFy8jR/cFMWiHSs8/zAVf/SWBCVtMQALtFzcq4uqz8U/Eq78VsAtZQ5ZYxG5Hu15nEJVV86LSLqww0=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFAzwOnKPtu1Ep2+RId3rd2FNz0GgACvjr3ieTm5kBJA/MbIPzP
 YrECHmzQjt+ZOPmpVyEb5YiedmY57lMk3DkqcAN1125RFDBYo1QJhonFBbGjfYHPB/E=
X-Gm-Gg: AZFdTZdvu56Ak1ZFgwGTH2TebhN7fGBhHnMKTE4QzRUMZjlTWmPQdlGmzhe1sZ8vDsC
 vMQP1I5flaBQThZRyTKAiDdJn+aqVdbBYZ7n56CTY5lpRXbKmQ/lbaRMgpjg0H9L/E+7nR/9Kqc
 fAMDRetvSg3iRfwNICV+f/WYZG84a/tsaHLCdeCAT6Vn+v9+RPH9kvjhbNRtAgfTB1dbAK/NhnM
 Da78FiEENYayTh8kN+OUAxh1uZvI8FlDvYg3cEWZmGRN7OnwkFXCHCOW2am6Zbcnx8DGfmHjzRI
 pictdZ0yb6sMMQvV9f9DbVvcH86eMXzVsyRle8fjbnaRK8YgJhyf1OTCHDqF0o+Phmp24JFccJ0
 YAy/Lppc5oFf1IAlGiEAAj2xFyaAV6rikQNXeUTeBKLYYUgpg+Ozb08YXaLqqRjg9dXsgrXgeew
 wSb/hUDAUf49SXX5XWH9eA4fu7x9UrINaQKYikc89mi09+gO3gt778YlGXdXYBM7CTD1SLoupG/
 gioCVlxQV7KFLvAddwrsGsB3Cy8yIUdDiTCYcNuDJfzRR8xWOSK3NwbbjmYDxqrgndT7o6I4Tdo
 CGwFXKc2BACJYdseV74r8gg3D3zq9emO7gf/fSbm
X-Received: by 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id
 5b1f17b1804b1-4bdcf8bd5f0mr472643875e9.7.1798709623647; 
 Thu, 31 Dec 2026 01:33:43 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4fe89esm870012065e9.15.2026.12.31.01.33.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 01:33:42 -0800 (PST)
Date: Thu, 31 Dec 2026 12:33:37 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Joshua Hay <joshua.a.hay@intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
 Madhu Chittim <madhu.chittim@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: [PATCH net] idpf: fix NULL dereference in idpf_idc_vdev_mtu_event()
Message-ID: <azYhcfY6DUqgFQ3l@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The idpf_idc_vport_dev_down() function sets vdev_info->adev to NULL but
keeps vdev_info.  A later MTU change calls idpf_idc_vdev_mtu_event(),
which does device_lock(&vdev_info->adev->dev) before it checks adev
for NULL.  Check for NULL first and use the local adev pointer.

Fixes: ed6e1c8796a4 ("idpf: implement IDC vport aux driver MTU change handler")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/net/ethernet/intel/idpf/idpf_idc.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_idc.c b/drivers/net/ethernet/intel/idpf/idpf_idc.c
index b6cd1c25ae5..bba595b994e 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_idc.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_idc.c
@@ -160,11 +160,14 @@ void idpf_idc_vdev_mtu_event(struct iidc_rdma_vport_dev_info *vdev_info,
 		/* RDMA is not enabled */
 		return;
 
+	adev = vdev_info->adev;
+	if (!adev)
+		return;
+
 	set_bit(event_type, event.type);
 
-	device_lock(&vdev_info->adev->dev);
-	adev = vdev_info->adev;
-	if (!adev || !adev->dev.driver)
+	device_lock(&adev->dev);
+	if (!adev->dev.driver)
 		goto unlock;
 	iadrv = container_of(adev->dev.driver,
 			     struct iidc_rdma_vport_auxiliary_drv,
@@ -172,7 +175,7 @@ void idpf_idc_vdev_mtu_event(struct iidc_rdma_vport_dev_info *vdev_info,
 	if (iadrv->event_handler)
 		iadrv->event_handler(vdev_info, &event);
 unlock:
-	device_unlock(&vdev_info->adev->dev);
+	device_unlock(&adev->dev);
 }
 
 /**
-- 
2.55.0

