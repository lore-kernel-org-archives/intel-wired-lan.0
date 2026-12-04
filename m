Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1B7606A322
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 01:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mHtE08kP;
	dkim=pass (2048-bit key, unprotected) header.d=shuye.dev header.i=@shuye.dev header.a=rsa-sha256 header.s=sig1 header.b=Ku+OxyWM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCFFB61AC7;
	Fri,  4 Dec 2026 01:25:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TBYzTN66zeBO; Fri,  4 Dec 2026 01:25:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0111361BF4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796347542;
	b=lYPasU5oKFR8XpSyQF27j6ofzen7NoIyAP5wFxnmzPC0FE0ae5DM48qKFOoDu6v7xG40
	 mhWgxlGH3Uv+Lr43SVxO/hME80LiBxGOFrfsUy9G9xXp3ZKkabgvClCL8grPk2XYEDwuB
	 Zr3aaQ5ejumBJS5xe4Xov0HasM7GzTq13+3f3YixPWuy6mnk2fP9nu0HtC61RkxvBedYf
	 whHYxdCNvuJRSsKZZJ6KAc14bo/0mZ4WNHjgadbmqeYPibdFzs+uor4JJs7tPGS36Uar9
	 8tq5i4r7MT+LMmS7TGDayscn7hbLrdwhx9pKyV4IrTUYv9hh4pTh1m/a9tT4MbMBlyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796347542;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:X-ICL-RepId:Dkim-Signature:mail-alias-created-date:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Change-ID:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-JNJ:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DdULOd4BBPyw/zYgeOUOZaUtwdP0vnyIFeLDJnGVxD8=;
	b=f0ciLZzdeFkOYc9gYMbJ+VC49X4BjLZaiLqEJULy9Zkb7gD95/b6TRN5EjX5nnvHM/86
	 j+bbOjoeANQRAVv0yi4XobHInu/Exj5IVnGZxc0oH/j9JuiLnYwdNaduTUpdxuqYVuge9
	 hvKAgEkF5kFfL+on4FjWQ83ekAPOAg68Yqu1eQVxuGjZJ2BYCeSmmAkjrhLJ7fa+qTbcN
	 Z1kLMnkhZSAMeiiT4ckDHRLzlKUcWEhjQarjHYNS6vgt0fHie+Ibczh6fm6HiV8zKkZCL
	 IvsNVn/LkA/t2XDcrgCw+HykIjgxiM+ijis5svpo0HS8GtTfwXtkVMWisJDYILpB9DA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796347542;
	bh=DdULOd4BBPyw/zYgeOUOZaUtwdP0vnyIFeLDJnGVxD8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mHtE08kPDMXkFuBzeVGjVys93YQCRSrP8w/3e3+i/1kMPVkCT67LOll4oKFTo4AyV
	 sQwwRJwOScKEK40g/vjAplBhtscLMzHpiG+e8/mc7LOY+BIP1wRQva2G6j/EtiEwqe
	 Mnjwj6SM48HvB4uW86QF9mfiDt8kjxGorpzLu9KtSHzVw8SnkRXMNVp+rENXwkMakP
	 3m5RvQXKPcPciJK+QX0S4gski3vdSGGJjmMP/6Z3Ug8iF6Sz5HLQg0OXCdFsrIF/wN
	 MNZLsV2mcn9vmm3bX3csrnccgRDNjVpwcqAxtCanrzjBikyOtupno8xr7Jtswjq/lM
	 8F6zYj7Seh4QA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0111361BF4;
	Fri,  4 Dec 2026 01:25:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 682112C7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 01:25:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4DC4D866AF
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 01:25:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YdttW7Ddvg6s for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 01:25:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2BBCB86347
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a01:b747:3001:200::6f"
X-Greylist: delayed 1068 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 04 Dec 2026 01:25:39 UTC
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=shuye.dev
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=shuye.dev header.i=@shuye.dev header.a=rsa-sha256
 header.s=sig1 header.b=Ku+OxyWM
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:b747:3001:200::6f; helo=outbound.st.icloud.com;
 envelope-from=hello@shuye.dev; receiver=<UNKNOWN> 
Received: from outbound.st.icloud.com (st-2003k-snip6-11.eps.apple.com
 [IPv6:2a01:b747:3001:200::6f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2BBCB86347
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 01:25:38 +0000 (UTC)
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-east-1a-10-percent-2 (Postfix) with ESMTPS id
 9A19B18002E9; Fri, 04 Dec 2026 01:07:44 +0000 (UTC)
X-ICL-RepId: 01a23e97-c8b7-7dc6-bfbb-addcfbee5497
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shuye.dev; s=sig1;
 t=1796346469; x=1827882469; bh=DdULOd4BBPyw/zYgeOUOZaUtwdP0vnyIFeLDJnGVxD8=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme;
 b=Ku+OxyWM1acXLRqGMIdDPJi7SA/gBJPKUap7P55W0I2mJatynkNVieycdXC+ILhfa63OXDGjiszMfG5yhAIk/IQ2BSXAnJrw2tcZT5yumY/9nhpkyCsv2MnvMiZPloyBohDxKPS37PkTa0HO6di1YWnwgZ47T6dZchE7qC7jB7kF0+AP02/VkjlGemExxELZwsXv5cQLIH2cjxStbQNMWc47cChYRmwC8+W2iLsAyTU89Tii7Ha5PKMEN+myUEO8fuVzSf6H6H2jSQsUdO38dHak2xeoyTIPDSuSRR5KAXEqZR/fM1w7ehw19s2Hg8wHGT89Ghl0j5f0IhrexPX0/w==
mail-alias-created-date: 1658105457252
Received: from shuye.dev (unknown [17.156.216.30])
 by p00-icloudmta-asmtp-us-east-1a-10-percent-2 (Postfix) with ESMTPSA id
 4BEE118002EC; Fri, 04 Dec 2026 01:07:42 +0000 (UTC)
From: Ye Shu <hello@shuye.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Vitaly Lifshits <vitaly.lifshits@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Ye Shu <hello@shuye.dev>
Subject: [PATCH] e1000e: add HP ZBook 8 G2i to disable K1 list
Date: Thu,  3 Dec 2026 17:06:05 -0800
Message-ID: <20261203-e1000e-hp-k1-v1-1-edb3eeab8bdc@shuye.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124022233.1234651-1-acelan.kao@canonical.com>
References: <20261124022233.1234651-1-acelan.kao@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261203-e1000e-hp-k1-902eb0e9473f
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2367; i=hello@shuye.dev;
 h=from:subject:message-id; bh=LqtF83jJ/9eclu9rceqj6hv6WUei9fk5qPTz7FyEfjs=;
 b=owEBbQKS/ZANAwAKAWrdZni68N7qAcsmYgBrEg+9tgypMVJU5uddvso4a/7FnwahwdhuCkpcU
 ra/VMoYiDOJAjMEAAEKAB0WIQTaiAWzOwE7Z7uq/ZNq3WZ4uvDe6gUCaxIPvQAKCRBq3WZ4uvDe
 6l4mD/9dCnpt5KDxW5hVO3duTD0HwWhkQQxVJq1YUl6rezPrenHDQ6IgJqtnWtXHZKvGZiCoS8L
 1orN8gRXmTymlsEHAmFSXVGgDQMOyn16ZguCVwijGPe+7D22t66chLt09Bjnv4MHM2B1K7FNp1B
 E8T3gp+zFP9NuxFYa5Ixu1MMj53NoMjoTzPTeMWZ1iOZEg+g23A/MsEjRqP+OSyV4WqfLY+1U1L
 z9UMQxnToY/No4+Vv+0Hak9xO4NOEcn6+G3YzjmxEf/RrZWaSXZxLg5WfgKnNOnzjAclef+o+Ww
 qVmevFBlAs0kCYQc65TY1j2hkCMrbzis/Tp+pQas9zYmLgSgZGhsz7NuM+F+ykH6zSSZg9hPq64
 ssJdiZUt9BZDhfL/fHeaVudgFYvnnx/ht2kHuSrlirYi0u//9RLqw75/XCdrY2/tCPqx4SNY1Qe
 ZqGS6krUDnETdpF2yGEVuzN4aAwavPqNvQBcAJJxAXyD3g65LvekRLryK7SdGBRM5o5sUj/lT8e
 7np94yIBCDhhvf57eqR3oLbKJtzYevGcxYpbXlgouJ72G60f9+f+sGSqGSa6NqJxtscfKPV901r
 yBVfp513129z9sv4M5RTtvgrF5zZh7foZ/VLAX4o4gF15z3WdIgtsJwsl74t227d68B+Z4XN+oE
 OhzXxOaalzS28 pQ==
X-Developer-Key: i=hello@shuye.dev; a=openpgp;
 fpr=F021058172993F4D228EDB6972FF4E8B377057DE
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwNCBTYWx0ZWRfX9zkKYyVB3ahA
 Xge9nsPlQpT65vtssjmFeg9MUwaCE1kkqgcYY/rfVuisdH+7P9Eo/teFjCMeTzKg9mJ5RIlcfsL
 a0Zlo5v5Ur200wfVvekYt/Tc1H+yByU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwNCBTYWx0ZWRfXwNurPVOiwYq3
 abG6c3GkPXjYkjkNje0WiWLEbfoHqbqsS5PrftaErkADSXV4IngkP4OgM6MkUBpViDS98karkDt
 fwM23dCwqoLSD3dq0JJnSrY4Ps0Uh3fvnmB5vTlcywAOOCow3ZThTolH9gCTt8xzdLhGstIeu6t
 8zJ8r9GJKUexe1pm+26QP/jJzjgo4Ryw9vpDHo+fufI77tjuIoGTEiH5eaRr9GlfNtqtFcNglgt
 Z+qmJ2TEO5SxuhFqdR0g8PYGWa87U8ng8vADUCmsIRt6VzjgsxgNoJ9zPA2PtcmJP1nFY5V9rIO
 bXdzBfko3IcdxSRFxOszp1MUDqstocppRu9N86g2pyicVA3jj4YLLO/hwmhLkw=
X-Authority-Info-Out: v=2.4 cv=as8nmiZV c=1 sm=1 tr=0 ts=6b121262
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22 a=f8hWg5bF6Sq_Vpf_tJwN:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=m6NeNKKqLUcoirgwMuIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: y9VQv-fgtjeVQdc-ly5KH-HmIzLVQGdx
X-Proofpoint-ORIG-GUID: y9VQv-fgtjeVQdc-ly5KH-HmIzLVQGdx
X-JNJ: AAAAAAABiMRznw80dPdPz2YYmwmfUhQMe6fNgDiQV9TqOR7mjWeJJofz5oHwSyxEKA9YNh
 /O/XLPOPolS0hAWPRKMX+Pa14/dvTEQnNWA9pm3eH4v4uB7NNd6/kT/InpS8o+vL6LLBVm
 ZM5y0Ua/O57rESANMczQ7CpiNEiuWKLlAyv9aRgNuTB5UuvdDAOGc/FSp/GShfgzuaJjo9
 vi5gXwADNJUypQ+4hFHSLq+6TCzsJC/A1pNLK1ojjtepFQ4eg+IRtYUdMueRGNLoQeAFH0
 1SzYg/3AYIDlGwT8+EYdFvZYwF8F9iGW8nfItvR8plzISIHXvMo4peiH2HLl7RFQIYogyR
 sX3oE2fu5Q5csY465Plpt6pKDERnxkB20SZ1XMLTvsbi0yBwYzGSs5QDrylIBygGfPEnP8
 eY840R/cFe4Qe4tEYbU2OeYYEOh9RfGDDDj0hJ/0m5jEuk5Wtt5rmBEdSUtNCOrhq5K8/Z
 x/enE1orhg6SBYjMVS26ieZOdcYRRQ48InV3f5u88Y1RasSHEQp8C1bL/tVFQp9kX/puGH
 qYnj+eotOgVVuRw3YyHlMdsTqHOewDpi4JBJS+6DN5w8d1SB1geBY1q8u0in0vxHmvvQ1Q
 1SrJI5BwhOuauDdTC33iJSDacvQo68BVBsZrscxZHG2Fnl19/VytpN6m0HDSwS2HxhxQzt
 qc6Vw9GTHgQaWEvmtNdoTDEjL0H7/BuDkOBH9hNIP5B1T7s3au1NZwhaT309kQiMQ7PHsI
 yi/219BRsysX3zWTL2YhGYb6Q/DNPEo1pvMsX5qraZQUIIME2dNP0F6U7JConun0DYvcgb
 b7uGWqjLdFb0j1n0xQNED3JxcAWVzgiRhBMgjLopkyza11J5lZI6bjYxKPDGA8hBXnVhE7
 h9QKbKfMyyDTqyLnzM1PrLoNprz17vQh1rl9Qpg906AJCujnmPOjx6V44CqfSOsO9rXPso
 bKSgNYBJl+VdKBM28XnkcAmtFRPsJs4dlUGw5Jit/nvim0443Q7XNrChgiK2jPF1xfZ9iZ
 HAGqqZNXOamGnJw/Ndq0B0nxqDaTYZg6XchK+29JVCytDIh+fmanhSIQdoJ8rRQZeC8se+
 LFsv6EVKZk4ygNNbYlHWDkCYn7VfpAbOSdVorlOY/bOwzCSsQzel6PxlP/awp5m0r9Y09i
 I3Dpx9dGDcCfSRP9pYrTzjOc9TwkAMsy7gK5bCqciSzeiGGQH+lXEEKom7O+RN5uLTA0jT
 2NXYrABIfW7rQtSS7LumwYjiEByKOWl+tFk7kx2fzdM5mvsiTemPy8vQG5YRjBaI8lDcVI
 +E+uHsznwNxa9vxvKB6GAMM0Grwz8i9wJ8up4/8uYjz0JZHoxehEFwlupRJDewky6eql9r
 QTmnT6wH9jZreUAVyD9D9RddA8KtMgPllbqDKZf9/F7S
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the HP ZBook 8 G2i 14 (Panther Lake, Intel I219 NIC [8086:57b3]),
enabling K1 causes intermittent failures to enter S0ix during s2idle,
despite CPU reaching package C10.

Failed suspend reports:
    intel_pmc_core INT33A1:00: CPU did not enter SLP_S0!!!

Disabling K1 through the ethtool private flag restores reliable S0ix
entry:
    sudo ethtool --set-priv-flags eno1 disable-k1 on

An A/B/A test within a single boot, using 120-second suspend cycles,
demonstrates the effectiveness:
    disable-k1 on:   6/6 successful (~116-119 s in S0ix)
    disable-k1 off:  1/4 successful (118, 0, 0, 0 s in S0ix)
    disable-k1 on:   4/4 successful (~115-119 s in S0ix)

This fix adds a DMI-specific exception to disable K1 by default on the
system.

Chia-Lin Kao reported a similar failure on a Dell system with the
same NIC device ID.

Cc: stable@vger.kernel.org
Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Link: https://lore.kernel.org/r/c4801ff7-7ff6-457e-b0a5-c2e633d35c59@shuye.dev
Signed-off-by: Ye Shu <hello@shuye.dev>
---
Adding this as part of AceLan's existing patch per prior discussion.
Link: https://lore.kernel.org/all/ac5537dd-2bd4-468a-b36c-2e99e1b710e0@intel.com/

I hope this is the right way to do it, but if not, please let me know
how.
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 7ecd2c9e8528..1159c8df0b3b 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -179,6 +179,13 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "HP EliteDesk 8 Mini G2i"),
 		},
 	},
+	{
+		.ident = "HP ZBook 8 G2i",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP ZBook 8 G2i"),
+		},
+	},
 	{}
 };
 

---
base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
change-id: 20261203-e1000e-hp-k1-902eb0e9473f
prerequisite-patch-id: af93524d750b48c08f9a1abbdb872008d212de5a
prerequisite-patch-id: 60a4a9799c8205921873df28e623e07ce257328a

Best regards,
--  
Ye Shu <hello@shuye.dev>

